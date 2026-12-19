#!/usr/bin/env python3
"""Build a TeleVip-X (com.tvx) variant with selected features skipped.

Usage: build.py out.apk [--skip Feature1,Feature2 ...]
Feature names: Premium RemoveSavingLimit SecretMedia AlwaysSaveMedia DownloadSpeed HideUpdate ForwardPatch
"""
import os, re, shutil, subprocess, sys, zipfile, hashlib, pathlib

ROOT = pathlib.Path(__file__).resolve().parent
TOOLS = ROOT / "tools"
BASE = ROOT / "dec-base"          # pristine decoded tree
DEC = ROOT / "dec"                # working copy
APKTOOL = TOOLS / "apktool.jar"
SIGNER = TOOLS / "uber-apk-signer.jar"
FEATURES_SMALI = "smali/com/tvx/Features.smali"

FEATURES = ["Premium", "RemoveSavingLimit", "SecretMedia",
            "AlwaysSaveMedia", "DownloadSpeed", "HideUpdate", "ForwardPatch"]
# fully-qualified signature each feature uses in Features.runAll
SIG = "Lio/github/libxposed/api/XposedModule;Ljava/lang/ClassLoader;)V"


def patch_runall(skip):
    p = DEC / FEATURES_SMALI
    txt = p.read_text()
    changed = []
    for feat in FEATURES:
        call = f"invoke-static {{p0, p1}}, Lcom/tvx/{feat};->install({SIG}"
        if feat in skip:
            if call not in txt:
                raise SystemExit(f"pattern not found for {feat}")
            txt = txt.replace(call, "nop                            # SKIPPED feature: " + feat)
            changed.append(f"skip {feat}")
    p.write_text(txt)
    return changed


def build_extra_dex():
    """Compile java/ (plain Java helpers) into a dex, shipped as classes2.dex.

    The hook bodies that need real reflection are written in Java and compiled with d8,
    instead of hand-assembled smali (which was silently dying without a log line).
    """
    src = ROOT / "java"
    if not src.is_dir() or not list(src.rglob("*.java")):
        return None
    classes = ROOT / "build" / "javac"
    outdir = ROOT / "build" / "extra"
    stubs = ROOT / "stubs"
    stub_classes = ROOT / "build" / "stubs"
    shutil.rmtree(classes, ignore_errors=True)
    shutil.rmtree(outdir, ignore_errors=True)
    shutil.rmtree(stub_classes, ignore_errors=True)
    classes.mkdir(parents=True)
    outdir.mkdir(parents=True)
    # stubs/ holds a compile-only copy of the libxposed API surface the java/ code calls;
    # the real classes are supplied by LSPosed at runtime, so the stubs are never packaged.
    cp = []
    if stubs.is_dir() and list(stubs.rglob("*.java")):
        stub_classes.mkdir(parents=True)
        stub_javas = [str(p) for p in stubs.rglob("*.java")]
        r = subprocess.run(["javac", "--release", "8", "-nowarn", "-d", str(stub_classes)] + stub_javas,
                           capture_output=True, text=True)
        if r.returncode != 0:
            raise SystemExit("javac (stubs) failed:\n" + r.stdout + r.stderr)
        cp = ["-cp", str(stub_classes)]
    javas = [str(p) for p in src.rglob("*.java")]
    r = subprocess.run(["javac", "--release", "8", "-nowarn"] + cp + ["-d", str(classes)] + javas,
                       capture_output=True, text=True)
    if r.returncode != 0:
        raise SystemExit("javac failed:\n" + r.stdout + r.stderr)
    cfiles = [str(p) for p in classes.rglob("*.class")]
    d8 = ["java", "-cp", str(TOOLS / "r8.jar"), "com.android.tools.r8.D8",
          "--min-api", "27", "--output", str(outdir)]
    if cp:
        d8 += ["--classpath", str(stub_classes)]
    r = subprocess.run(d8 + cfiles, capture_output=True, text=True)
    if r.returncode != 0 or not (outdir / "classes.dex").exists():
        raise SystemExit("d8 failed:\n" + r.stdout + r.stderr)
    print("extra dex:", len(cfiles), "classes ->", (outdir / "classes.dex").stat().st_size, "bytes")
    return outdir / "classes.dex"


def main():
    args = sys.argv[1:]
    out = args[0]
    skip = set()
    i = 1
    while i < len(args):
        if args[i] == "--skip":
            skip = {s.strip() for s in args[i + 1].split(",") if s.strip()}
            i += 2
        else:
            i += 1
    unknown = skip - set(FEATURES)
    if unknown:
        raise SystemExit(f"unknown features: {unknown}")

    if DEC.exists():
        shutil.rmtree(DEC)
    shutil.copytree(BASE, DEC)

    # overlay: drop replacement files (e.g. a rewritten feature) on top of the decoded tree
    overlay = ROOT / "overlay"
    if overlay.is_dir():
        for src in overlay.rglob("*"):
            if src.is_file():
                rel = src.relative_to(overlay)
                dst = DEC / rel
                dst.parent.mkdir(parents=True, exist_ok=True)
                shutil.copy(src, dst)
                print("overlay:", rel)

    print("patched:", patch_runall(skip))

    extra_dex = build_extra_dex()

    built = ROOT / "build" / "unsigned.apk"
    built.parent.mkdir(exist_ok=True)
    r = subprocess.run(["java", "-jar", str(APKTOOL), "b", str(DEC), "-o", str(built)],
                       capture_output=True, text=True)
    print(r.stdout[-3000:], r.stderr[-3000:])
    if r.returncode != 0:
        raise SystemExit("apktool build failed")

    # drop the ORIGINAL signer's stale v1 signature files, otherwise the fresh
    # v2/v3 signature sits next to ANDROIDD.SF/.RSA and installs fail on a cert mismatch
    tmp = ROOT / "build" / "clean.apk"
    with zipfile.ZipFile(built) as zin, zipfile.ZipFile(tmp, "w", zipfile.ZIP_DEFLATED) as zout:
        dropped = []
        for item in zin.infolist():
            n = item.filename
            if (n.startswith("META-INF/") and n.upper().endswith((".SF", ".RSA", ".DSA", ".EC"))
                    or n == "META-INF/MANIFEST.MF"):
                dropped.append(n)
                continue
            zout.writestr(item, zin.read(n))
        if extra_dex is not None:
            # ART loads classesN.dex natively on API 21+, no multidex library needed
            idx = 2
            while f"classes{idx}.dex" in zin.namelist():
                idx += 1
            zout.write(str(extra_dex), f"classes{idx}.dex")
            print(f"injected classes{idx}.dex")
    print("dropped stale signature entries:", dropped)
    built = tmp

    sigdir = ROOT / "build" / "signed"
    shutil.rmtree(sigdir, ignore_errors=True)
    r = subprocess.run(["java", "-jar", str(SIGNER), "-a", str(built),
                        "--allowResign", "-o", str(sigdir)], capture_output=True, text=True)
    print(r.stdout[-3000:], r.stderr[-3000:])
    if r.returncode != 0:
        raise SystemExit("signer failed")

    cand = list(sigdir.glob("*.apk"))
    assert len(cand) == 1, cand
    shutil.copy(cand[0], out)
    h = hashlib.sha256(pathlib.Path(out).read_bytes()).hexdigest()
    print("OUT", out, h, os.path.getsize(out), "bytes")
    with zipfile.ZipFile(out) as z:
        print("assets/xposed_init:", z.read("assets/xposed_init").decode().strip())
        print("has META-INF/xposed/module.prop:", "META-INF/xposed/module.prop" in z.namelist())


if __name__ == "__main__":
    main()
