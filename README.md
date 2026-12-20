# TeleVip-X 自适配版（Telegram 13.4.6 / 74211）

[![License: MITNC-1.0](https://img.shields.io/badge/License-MITNC--1.0-red.svg)](LICENSE)

> Telegram 的 LSPosed 增强模块 **TeleVip-X**（`com.tvx`）的适配修改版：
> 支持官方版 Telegram `org.telegram.messenger`（13.4.6 / 74211），重写 **DownloadSpeed** 修复「部分群组图片灰底白叉、加载不出来」的问题，
> 并合入 **转发限制解除**（原独立模块 `com.tvx.fwdpatch` / TVX-FwdPatch 2.1）的全部 hook。

本仓库是个人自用修改版，与 TeleVip-X 原作者及 Telegram 官方均无关。仓库里同时附带了
**配套的 Telegram 客户端版本**（13.4.6 / 74211，split APK）用于对照测试。

**仅适配 Telegram 13.4.6（versionCode 74211，包名 `org.telegram.messenger`）；其他版本未测试。**

## 中文

### 改了什么（相对原版 TeleVip-X）

**一、只适配官方版 Telegram（`org.telegram.messenger`，13.4.6 / 74211）**

| 项 | 原版 | 本版 |
|---|---|---|
| 作用域 `res/values/arrays.xml` | `org.telegram.messenger.web` | 仅 `org.telegram.messenger`（并新增 `META-INF/xposed/scope.list`，同值） |
| `Entry` 包名判断 | 只认 `...messenger.web`（且逻辑有问题） | 仅 `org.telegram.messenger`，其他包名直接跳过 |
| `Entry` 版本门 | 74219（`0x121eb`） | 仅 74211（`0x121e3`），不匹配时全部功能跳过并写日志 |
| 模块版本 | 1.0 / versionCode 1 | 1.1 / versionCode 2 |
| 模块描述 | — | `Telegram 13.4.6 本地会员/增强 + 转发限制解除` |

**二、重写 DownloadSpeed（修复图片加载不出来的 bug）**

原版的 DownloadSpeed 会 hook 短类名 `j74`（即 `FileLoadOperation`）的无参 `r()V`，
然后**遍历该对象的所有 int 字段做“按值盲改”**：

- `0x20000` / `0x80000` → `0x80000`（128K/512K → 512K）
- `4` → `8`
- `0x4000` / `0xf00` / `0x1000` → `0xfa0`（16384/3840/4096 → 4000）

短类名在 TG 版本间会漂移，而且按值匹配会误改状态机字段（例如 `state == 4` 被改成 8），
导致部分文件的下载流程卡死 → **部分群组/频道的图片一直灰底 + 白色 ×**（文字消息正常，iOS 正常）。

本版的修法（见 `java/com/tvx/SpeedBoost.java` + `overlay/smali/com/tvx/DownloadSpeed.smali`）：

- hook 仍然针对 `FileLoadOperation.r()V`，但字段改写改为**按字段名**只改 4 个下载参数：
  - `n`：chunk size → `0x80000`（512 KB）
  - `o`、`p`：并发/请求数 → `8`
  - `q`：请求上限 → `0x7d000000 / 0x80000` = 4000
- 字段改写逻辑用 Java 写（编译成 `classes2.dex`），smali 里只剩 hook 壳，避免手写 smali 被 ART 校验器静默拒绝执行。

**三、合并转发限制解除（ForwardPatch，来自 TVX-FwdPatch 2.1）**

解除 Telegram 的 `noforwards`（禁止转发）客户端限制。原有 `RemoveSavingLimit` 已覆盖两个 hook
（`s07.w()Z → true` canForwardMessage、`x87.m2(Chat)Z → false` isChatNoForwards）；
本次合入其余 hook（`java/com/tvx/ForwardPatch.java`，由 `Features.runAll` 调用）：

| hook | 行为 |
|---|---|
| `vr1.z7()Z` | 恒 `false`（ChatActivity.hasSelectedNoforwardsMessage） |
| `x87.Q2(TLRPC$UserFull)Z` | 恒 `false`（MessagesController 用户级 noforwards 判断） |
| `TLRPC$Message.TLdeserialize` | 反序列化后把字段 `noforwards` 置 `false` |
| `TLRPC$Chat.TLdeserialize`（3 参 + 4 参） | 反序列化后把字段 `noforwards` 置 `false` |
| `TLRPC$UserFull.TLdeserialize` | 反序列化后把 `noforwards_peer_enabled`、`noforwards_my_enabled` 置 `false` |

说明：

- 短类名（`vr1`/`s07`/`x87` 等）只在 Telegram 13.4.6 / 74211 上验证过，**其他版本未测试**；
  门控会在非 74211 时跳过全部功能并在 LSPosed 日志写「版本不匹配」。
- 客户端 hook 只绕过客户端校验；服务端直接拒绝的操作无法绕过。

其余功能全部保留：Premium（会员）、RemoveSavingLimit（去保存/转发限制）、SecretMedia（敏感媒体）、AlwaysSaveMedia（菜单可保存）、HideUpdate（隐藏更新）。

另附 **`v1-noDownloadSpeed.apk`**：不做加速、直接跳过 DownloadSpeed 整项的保守版本（备选）。

### 安装

模块有签名（与原版同一张 uber-apk-signer 调试证书，SHA-256 `1E:08:A9:03:AE:F9:C3:A7:21:51:0B:64:EC:76:4D:01:D3:D0:94:EB:95:41:61:B6:25:44:EA:8F:18:7B:59:53`），
与旧版一致，可**覆盖安装**，无需卸载，LSPosed 里已勾好的作用域/启用状态都保留：

```bash
adb push apk/v11-merged.apk /data/local/tmp/tvx.apk
adb shell 'su -c "pm install -r /data/local/tmp/tvx.apk"'
adb shell 'su -c "rm -f /data/local/tmp/tvx.apk"'
```

然后在 LSPosed 里启用 `TeleVip-X`（`com.tvx`），作用域只勾 `org.telegram.messenger`，
强停并重启 Telegram。装好后建议在 LSPosed 日志确认出现 `ForwardPatch: 已 hook ...` 6 条。

（如果装的是别的证书的 TeleVip-X，需要先卸载旧版再装。）

### 文件清单

| 文件 | 说明 | SHA-256 |
|---|---|---|
| `apk/v11-merged.apk` | **最终版**（74211 适配 + DownloadSpeed Java 重写 + 转发限制解除 ForwardPatch） | `4240c073156039e53497fb9e332941daeaee44c4b5dcc05af2bc89a914587a51` |
| `apk/v10-java.apk` | 上一版（无 ForwardPatch） | `06336d763e24cb1c1d9690b582db990bf600a9e35565be99fa54f27fafd9bbbb` |
| `apk/v1-noDownloadSpeed.apk` | 备选：跳过 DownloadSpeed 的保守版（旧版，无 ForwardPatch） | `c7654f8131c61398b8225f7c12beab7c008f133021b9f4247a476802e0511193` |
| `apk/orig-tvx.apk` | 修改基线：已适配 74211、未修 DownloadSpeed | `c7614694097df7a4f079750a0af7d7779808f7c30466928911d57e3b52420e69` |
| `tg-app/base.apk` | Telegram 13.4.6（74211）base | `7c2e315dd71ca44bd17e32badb36fd21ae3d14d8e531c6c9e716b74e257dcdca` |
| `tg-app/split_config.arm64_v8a.apk` | Telegram 13.4.6 arm64 原生库 split | `29459c86ef7657a123e3e93fb13d590121fde4f9cbf36e4caeb8cc92902c23dc` |
| `tg-app/split_config.xxxhdpi.apk` | Telegram 13.4.6 分辨率 split | `5d733d2da1de891916189517d19f42066ca5321348a7cbc9bb68d9114e8b2bd7` |
| `build.py` | 变体构建脚本（`--skip Feature1,Feature2`） | — |
| `dec-base/` | apktool 反编译基线（对应 `orig-tvx.apk` 的 74211 适配版） | — |
| `java/com/tvx/SpeedBoost.java` | DownloadSpeed 的字段改写实现（编译成 `classes2.dex`） | — |
| `java/com/tvx/ForwardPatch.java` | 转发限制解除的其余 hook（vr1.z7、x87.Q2、TLdeserialize 清零） | — |
| `overlay/smali/com/tvx/DownloadSpeed.smali` | 重写后的 DownloadSpeed hook 壳 | — |
| `stubs/` | 仅编译用的 libxposed API 桩类，**不打包进 APK** | — |
| `tools/` | 构建工具说明（jar 需自行下载，见 `tools/README.md`） | — |

> `tg-app/` 里的三个文件是从本机已安装的官方 Telegram 13.4.6（74211）拉出来的 split APK，仅用于版本对照与测试；
> 安装请使用官方渠道（或 `adb install-multiple` 三个文件）。Telegram 客户端版权归 Telegram FZ-LLC 所有。

### 构建

```bash
# 先按 tools/README.md 把 apktool.jar / uber-apk-signer.jar / r8.jar 放到 tools/
python3 build.py apk/v11-merged.apk       # 生成最终版（含 ForwardPatch）
# 或跳过转发限制解除：
python3 build.py apk/v11-merged-noFwd.apk --skip ForwardPatch
```

构建流程：复制 `dec-base/` → 叠加 `overlay/` → 按 `--skip` 把 `Features.runAll()` 里对应 `invoke-static` 改成 `nop`
→ `javac` 编译 `stubs/`（仅编译类路径，不打进 dex）→ `javac` 编译 `java/` 并用 r8 的 D8 生成 `classes2.dex`
→ apktool 打包 → 去掉旧 v1 签名 → uber-apk-signer 签名。

### 已测试

- Android 16 arm64（LSPosed，已 root）
- Telegram 官方版 13.4.6（versionCode 74211）——**仅此版本；其他版本未测试**
- `v11-merged.apk`：LSPosed 日志 `ForwardPatch: 已 hook ...` 6 条全部命中；实测转发限制解除、原功能正常
- 旧版 v10：图片灰底白叉问题修复，日志 `n/o/p/q ok, oldChunk=131072 → 512KB/8`

### 回滚

```bash
adb push apk/v10-java.apk /data/local/tmp/tvx.apk
adb shell 'su -c "pm install -r -d /data/local/tmp/tvx.apk"'   # -d 允许版本号降级
```

### 注意

- 仅适用于 Telegram 13.4.6 / 74211（`org.telegram.messenger`）；其他版本未测试，门控会跳过全部功能。
- 客户端 hook 只解除客户端侧限制；服务端直接拒绝的操作无法绕过。
- 本仓库仅为个人自用的修改记录，不保证任何功能/账号安全效果，使用风险自负。

---

## English

> Adapted build of the LSPosed module **TeleVip-X** (`com.tvx`) for the official Telegram
> `org.telegram.messenger` (13.4.6 / 74211), with a rewritten **DownloadSpeed** that fixes
> "some groups' images stay grey with a white × and never load", and the **no-forwards
> (noforwards) lifting hooks** merged in (formerly the standalone `com.tvx.fwdpatch` /
> TVX-FwdPatch 2.1 module).
> Personal fork; not affiliated with the TeleVip-X author or Telegram. The matching Telegram
> 13.4.6 (74211) split APKs are bundled for version-matching tests.
> **Only Telegram 13.4.6 (versionCode 74211, package `org.telegram.messenger`) is adapted and tested; other versions are untested.**

### What changed vs. stock TeleVip-X

**1. Adapted only to the official Telegram build (`org.telegram.messenger`, 13.4.6 / 74211)**

| Item | Stock | This build |
|---|---|---|
| scope `res/values/arrays.xml` | `org.telegram.messenger.web` | only `org.telegram.messenger` (+ `META-INF/xposed/scope.list`, same value) |
| `Entry` package check | web only (and inverted logic) | only `org.telegram.messenger`, everything else skipped |
| `Entry` version gate | 74219 (`0x121eb`) | only 74211 (`0x121e3`); mismatch skips everything and logs |
| module version | 1.0 / versionCode 1 | 1.1 / versionCode 2 |
| module description | — | `Telegram 13.4.6 本地会员/增强 + 转发限制解除` |

**2. Rewritten DownloadSpeed (fixes the image loading bug)**

Stock DownloadSpeed hooks the short class name `j74` (`FileLoadOperation`) `r()V`, then **walks every
int field of the object and rewrites by value** (`0x20000/0x80000 → 0x80000`, `4 → 8`,
`0x4000/0xf00/0x1000 → 0xfa0`). Short names drift between TG versions, and value matching also hits
state-machine fields (e.g. `state == 4` becomes 8), leaving downloads stuck — photos in some
groups/channels show the grey placeholder with a white × (text messages fine, iOS fine).

This build (`java/com/tvx/SpeedBoost.java` + `overlay/smali/com/tvx/DownloadSpeed.smali`):

- still hooks `FileLoadOperation.r()V`, but rewrites **by field name**, only 4 download parameters:
  - `n`: chunk size → `0x80000` (512 KB)
  - `o`, `p`: concurrency / request count → `8`
  - `q`: request cap → `0x7d000000 / 0x80000` = 4000
- the field logic is written in Java (compiled into `classes2.dex`); smali keeps only the hook shell
  (hand-written smali was being rejected silently by ART's verifier).

**3. Merged no-forwards hooks (ForwardPatch, from TVX-FwdPatch 2.1)**

Lifts Telegram's client-side `noforwards` restriction. The existing `RemoveSavingLimit` already hooks
`s07.w()Z → true` (canForwardMessage) and `x87.m2(Chat)Z → false` (isChatNoForwards); this adds the rest
(`java/com/tvx/ForwardPatch.java`, called from `Features.runAll`):

| hook | behaviour |
|---|---|
| `vr1.z7()Z` | always `false` (ChatActivity.hasSelectedNoforwardsMessage) |
| `x87.Q2(TLRPC$UserFull)Z` | always `false` (MessagesController user-level noforwards check) |
| `TLRPC$Message.TLdeserialize` | after deserialize, field `noforwards = false` |
| `TLRPC$Chat.TLdeserialize` (3-arg + 4-arg) | after deserialize, field `noforwards = false` |
| `TLRPC$UserFull.TLdeserialize` | after deserialize, `noforwards_peer_enabled` / `noforwards_my_enabled = false` |

Notes:

- Short class names (`vr1`/`s07`/`x87` …) are verified only against Telegram 13.4.6 / 74211;
  **other versions are untested** — the gate skips all features on any other versionCode and logs a mismatch.
- Client-side hooks only lift client-side checks; anything the server itself rejects cannot be bypassed.

All other features are kept: Premium, RemoveSavingLimit, SecretMedia, AlwaysSaveMedia, HideUpdate.

`v1-noDownloadSpeed.apk` is the conservative alternative that simply skips DownloadSpeed (old build, no ForwardPatch).

### Install

Signed with the same uber-apk-signer debug certificate as the stock module
(SHA-256 `1E:08:A9:03:AE:F9:C3:A7:21:51:0B:64:EC:76:4D:01:D3:D0:94:EB:95:41:61:B6:25:44:EA:8F:18:7B:59:53`),
so it installs over the existing one with `pm install -r` — no uninstall, LSPosed scope/state kept:

```bash
adb push apk/v11-merged.apk /data/local/tmp/tvx.apk
adb shell 'su -c "pm install -r /data/local/tmp/tvx.apk"'
adb shell 'su -c "rm -f /data/local/tmp/tvx.apk"'
```

Then enable `TeleVip-X` (`com.tvx`) in LSPosed with scope `org.telegram.messenger` only,
force-stop and reopen Telegram. In the LSPosed log you should see six `ForwardPatch: 已 hook ...` lines.

(A build signed with a different key requires uninstalling the old module first.)

### Files

| File | Description | SHA-256 |
|---|---|---|
| `apk/v11-merged.apk` | **final** (74211 adaptation + Java DownloadSpeed + merged ForwardPatch) | `4240c073156039e53497fb9e332941daeaee44c4b5dcc05af2bc89a914587a51` |
| `apk/v10-java.apk` | previous build (no ForwardPatch) | `06336d763e24cb1c1d9690b582db990bf600a9e35565be99fa54f27fafd9bbbb` |
| `apk/v1-noDownloadSpeed.apk` | alternative: DownloadSpeed skipped (old build, no ForwardPatch) | `c7654f8131c61398b8225f7c12beab7c008f133021b9f4247a476802e0511193` |
| `apk/orig-tvx.apk` | baseline: adapted to 74211, bug not fixed | `c7614694097df7a4f079750a0af7d7779808f7c30466928911d57e3b52420e69` |
| `tg-app/base.apk` | Telegram 13.4.6 (74211) base | `7c2e315dd71ca44bd17e32badb36fd21ae3d14d8e531c6c9e716b74e257dcdca` |
| `tg-app/split_config.arm64_v8a.apk` | Telegram 13.4.6 arm64 split | `29459c86ef7657a123e3e93fb13d590121fde4f9cbf36e4caeb8cc92902c23dc` |
| `tg-app/split_config.xxxhdpi.apk` | Telegram 13.4.6 density split | `5d733d2da1de891916189517d19f42066ca5321348a7cbc9bb68d9114e8b2bd7` |
| `build.py` | variant builder (`--skip Feature1,Feature2`) | — |
| `dec-base/` | apktool decode baseline (matches the 74211 adaptation of `orig-tvx.apk`) | — |
| `java/com/tvx/SpeedBoost.java` | DownloadSpeed field rewriter (compiled to `classes2.dex`) | — |
| `java/com/tvx/ForwardPatch.java` | remaining no-forwards hooks (vr1.z7, x87.Q2, TLdeserialize field clears) | — |
| `overlay/smali/com/tvx/DownloadSpeed.smali` | rewritten DownloadSpeed hook shell | — |
| `stubs/` | compile-only libxposed API stubs, **not packaged** | — |
| `tools/` | build tool notes (download the jars, see `tools/README.md`) | — |

> The three `tg-app/` files were pulled from the official Telegram 13.4.6 (74211) installed on the
> test device — for version matching only. Telegram is © Telegram FZ-LLC.

### Build

```bash
# fetch apktool.jar / uber-apk-signer.jar / r8.jar into tools/ (see tools/README.md)
python3 build.py apk/v11-merged.apk
python3 build.py apk/v11-merged-noFwd.apk --skip ForwardPatch
```

Pipeline: copy `dec-base/` → overlay `overlay/` → `nop` the skipped `invoke-static` lines in
`Features.runAll()` → `javac` `stubs/` (compile-only classpath, never packaged) → `javac` `java/` and D8
it into `classes2.dex` → apktool build → strip old v1 signature files → uber-apk-signer.

### Tested

- Android 16 arm64 (LSPosed, rooted)
- Telegram official 13.4.6 (versionCode 74211) — **this version only; other versions untested**
- `v11-merged.apk`: all six `ForwardPatch: 已 hook ...` lines present in the LSPosed log; forwarding
  restriction lifted in real use; existing features intact
- previous v10: grey/× group images load normally; log shows `n/o/p/q ok, oldChunk=131072 → 512KB/8`

### Rollback

```bash
adb push apk/v10-java.apk /data/local/tmp/tvx.apk
adb shell 'su -c "pm install -r -d /data/local/tmp/tvx.apk"'   # -d allows the version downgrade
```

### Notes

- Only for Telegram 13.4.6 / 74211 (`org.telegram.messenger`); other versions are untested and the
  gate skips all features there.
- Client-side hooks only lift client-side checks; server-side rejects are unaffected.
- Personal fork for research/self-use; no warranty of any effect on account safety.

## License

本仓库的适配改动以 [MITNC-1.0（MIT + NO CLAUDE）](LICENSE) 发布（`LicenseRef-MITNC-1.0`，source-available，非 OSI 开源）。原版 TeleVip-X 及仓库内附带的 Telegram 客户端不在本许可范围内，权利归各自权利人。

The adaptation changes in this repository are released under [MITNC-1.0 (MIT + NO CLAUDE)](LICENSE). The original TeleVip-X module and the bundled Telegram client are not covered by this license.
