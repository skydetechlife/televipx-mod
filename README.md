# TeleVip-X 自适配版（Telegram 13.4.6 / 74211）

> Telegram 的 LSPosed 增强模块 **TeleVip-X**（`com.tvx`）的适配修改版：
> 支持官方版 Telegram `org.telegram.messenger`（13.4.6 / 74211），并重写 **DownloadSpeed**，
> 修复「部分群组图片灰底白叉、加载不出来」的问题。

本仓库是个人自用修改版，与 TeleVip-X 原作者及 Telegram 官方均无关。仓库里同时附带了
**配套的 Telegram 客户端版本**（13.4.6 / 74211，split APK）用于对照测试。

## 中文

### 改了什么（相对原版 TeleVip-X）

原版 TeleVip-X 只适配 Play 版 Telegram（`org.telegram.messenger.web`，versionCode 74219）。
本仓库做了两层修改：

**一、适配官方版 Telegram（`org.telegram.messenger`，74211）**

| 项 | 原版 | 本版 |
|---|---|---|
| 作用域 `res/values/arrays.xml` | `org.telegram.messenger.web` | `org.telegram.messenger` + `org.telegram.messenger.web`（两者） |
| `Entry` 包名判断 | 只认 `...messenger.web` | 两个包名都通过 |
| `Entry` 版本门 | 74219（`0x121eb`） | 74211（`0x121e3`）与 74219 都放行 |
| 模块描述 | — | `Telegram 13.4.6 本地会员/增强（自适配版）` |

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

其余功能全部保留：Premium（会员）、RemoveSavingLimit（去保存/转发限制）、
SecretMedia（敏感媒体）、AlwaysSaveMedia（菜单可保存）、HideUpdate（隐藏更新）。

另附 **`v1-noDownloadSpeed.apk`**：不做加速、直接跳过 DownloadSpeed 整项的保守版本（备选）。

### 安装

模块有签名（与原版同一张 uber-apk-signer 调试证书，SHA-256 `1E:08:A9:03:AE:F9:C3:A7:21:51:0B:64:EC:76:4D:01:D3:D0:94:EB:95:41:61:B6:25:44:EA:8F:18:7B:59:53`），
与原版一致，可**覆盖安装**，无需卸载，LSPosed 里已勾好的作用域/启用状态都保留：

```bash
adb push apk/v10-java.apk /data/local/tmp/tvx.apk
adb shell 'su -c "pm install -r /data/local/tmp/tvx.apk"'
adb shell 'su -c "rm -f /data/local/tmp/tvx.apk"'
```

然后在 LSPosed 里启用 `TeleVip-X`（`com.tvx`），作用域勾 `org.telegram.messenger`，强制停止并重启 Telegram。

（如果装的是别的证书的 TeleVip-X，需要先卸载旧版再装。）

### 文件清单

| 文件 | 说明 | SHA-256 |
|---|---|---|
| `apk/v10-java.apk` | **最终版**（适配 74211 + DownloadSpeed Java 重写） | `06336d763e24cb1c1d9690b582db990bf600a9e35565be99fa54f27fafd9bbbb` |
| `apk/v1-noDownloadSpeed.apk` | 备选：跳过 DownloadSpeed 的保守版 | `c7654f8131c61398b8225f7c12beab7c008f133021b9f4247a476802e0511193` |
| `apk/orig-tvx.apk` | 修改基线：已适配 74211、未修 DownloadSpeed | `c7614694097df7a4f079750a0af7d7779808f7c30466928911d57e3b52420e69` |
| `tg-app/base.apk` | Telegram 13.4.6（74211）base | `7c2e315dd71ca44bd17e32badb36fd21ae3d14d8e531c6c9e716b74e257dcdca` |
| `tg-app/split_config.arm64_v8a.apk` | Telegram 13.4.6 arm64 原生库 split | `29459c86ef7657a123e3e93fb13d590121fde4f9cbf36e4caeb8cc92902c23dc` |
| `tg-app/split_config.xxxhdpi.apk` | Telegram 13.4.6 分辨率 split | `5d733d2da1de891916189517d19f42066ca5321348a7cbc9bb68d9114e8b2bd7` |
| `build.py` | 变体构建脚本（`--skip Feature1,Feature2`） | — |
| `dec-base/` | apktool 反编译基线（对应 `orig-tvx.apk`） | — |
| `java/com/tvx/SpeedBoost.java` | DownloadSpeed 的字段改写实现（编译成 `classes2.dex`） | — |
| `overlay/smali/com/tvx/DownloadSpeed.smali` | 重写后的 DownloadSpeed hook 壳 | — |
| `tools/` | 构建工具说明（jar 需自行下载，见 `tools/README.md`） | — |

> `tg-app/` 里的三个文件是从本机已安装的官方 Telegram 13.4.6（74211）拉出来的 split APK，仅用于版本对照与测试；
> 安装请使用官方渠道（或 `adb install-multiple` 三个文件）。Telegram 客户端版权归 Telegram FZ-LLC 所有。

### 构建

```bash
# 先按 tools/README.md 把 apktool.jar / uber-apk-signer.jar / r8.jar 放到 tools/
python3 build.py v10-java.apk              # 生成最终版（overlay + java 重写）
# 或生成跳过 DownloadSpeed 的保守版：
python3 build.py v1-noDownloadSpeed.apk --skip DownloadSpeed
```

构建流程：复制 `dec-base/` → 叠加 `overlay/` → 按 `--skip` 把 `Features.runAll()` 里对应 `invoke-static` 改成 `nop`
→ `javac` 编译 `java/` 并用 r8 的 D8 生成 `classes2.dex` → apktool 打包 → 去掉旧 v1 签名 → uber-apk-signer 签名。

### 已测试

- Android 16 arm64（LSPosed，已 root）
- Telegram 官方版 13.4.6（versionCode 74211）
- 现象验证：安装 `v10-java.apk` 后，原先灰底白叉的群组图片可正常加载；模块日志显示
  `n/o/p/q ok, oldChunk=131072 → 512KB/8`；Premium 等其余功能照常。

### 回滚

```bash
adb push apk/orig-tvx.apk /data/local/tmp/tvx.apk   # 或 backup 里的原版
adb shell 'su -c "pm install -r /data/local/tmp/tvx.apk"'
```

### 注意

- 仅适用于 Telegram 13.4.6 / 74211（以及 Play 版 74219）；其它 TG 版本短类名可能不同，功能会跳过。
- 本仓库仅为个人自用的修改记录，不保证任何功能/账号安全效果，使用风险自负。

---

## English

> Adapted build of the LSPosed module **TeleVip-X** (`com.tvx`) for the official Telegram
> `org.telegram.messenger` (13.4.6 / 74211), with a rewritten **DownloadSpeed** that fixes
> "some groups' images stay grey with a white × and never load".
> Personal fork; not affiliated with the TeleVip-X author or Telegram. The matching Telegram
> 13.4.6 (74211) split APKs are bundled for version-matching tests.

### What changed vs. stock TeleVip-X

The stock module only targets the Play build (`org.telegram.messenger.web`, versionCode 74219).
Two layers of changes here:

**1. Adapted to the official Telegram build (`org.telegram.messenger`, 74211)**

| Item | Stock | This build |
|---|---|---|
| scope `res/values/arrays.xml` | `org.telegram.messenger.web` | `org.telegram.messenger` + `org.telegram.messenger.web` |
| `Entry` package check | web only | accepts both package names |
| `Entry` version gate | 74219 (`0x121eb`) | allows 74211 (`0x121e3`) and 74219 |
| module description | — | `Telegram 13.4.6 本地会员/增强（自适配版）` |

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

All other features are kept: Premium, RemoveSavingLimit, SecretMedia, AlwaysSaveMedia, HideUpdate.

`v1-noDownloadSpeed.apk` is the conservative alternative that simply skips DownloadSpeed.

### Install

Signed with the same uber-apk-signer debug certificate as the stock module
(SHA-256 `1E:08:A9:03:AE:F9:C3:A7:21:51:0B:64:EC:76:4D:01:D3:D0:94:EB:95:41:61:B6:25:44:EA:8F:18:7B:59:53`),
so it installs over the existing one with `pm install -r` — no uninstall, LSPosed scope/state kept:

```bash
adb push apk/v10-java.apk /data/local/tmp/tvx.apk
adb shell 'su -c "pm install -r /data/local/tmp/tvx.apk"'
adb shell 'su -c "rm -f /data/local/tmp/tvx.apk"'
```

Then enable `TeleVip-X` (`com.tvx`) in LSPosed with scope `org.telegram.messenger`, force-stop and
reopen Telegram. (A build signed with a different key requires uninstalling the old module first.)

### Files

| File | Description | SHA-256 |
|---|---|---|
| `apk/v10-java.apk` | **final** (74211 adaptation + Java DownloadSpeed) | `06336d763e24cb1c1d9690b582db990bf600a9e35565be99fa54f27fafd9bbbb` |
| `apk/v1-noDownloadSpeed.apk` | alternative: DownloadSpeed skipped | `c7654f8131c61398b8225f7c12beab7c008f133021b9f4247a476802e0511193` |
| `apk/orig-tvx.apk` | baseline: adapted to 74211, bug not fixed | `c7614694097df7a4f079750a0af7d7779808f7c30466928911d57e3b52420e69` |
| `tg-app/base.apk` | Telegram 13.4.6 (74211) base | `7c2e315dd71ca44bd17e32badb36fd21ae3d14d8e531c6c9e716b74e257dcdca` |
| `tg-app/split_config.arm64_v8a.apk` | Telegram 13.4.6 arm64 split | `29459c86ef7657a123e3e93fb13d590121fde4f9cbf36e4caeb8cc92902c23dc` |
| `tg-app/split_config.xxxhdpi.apk` | Telegram 13.4.6 density split | `5d733d2da1de891916189517d19f42066ca5321348a7cbc9bb68d9114e8b2bd7` |
| `build.py` | variant builder (`--skip Feature1,Feature2`) | — |
| `dec-base/` | apktool decode baseline (matches `orig-tvx.apk`) | — |
| `java/com/tvx/SpeedBoost.java` | DownloadSpeed field rewriter (compiled to `classes2.dex`) | — |
| `overlay/smali/com/tvx/DownloadSpeed.smali` | rewritten DownloadSpeed hook shell | — |
| `tools/` | build tool notes (download the jars, see `tools/README.md`) | — |

> The three `tg-app/` files were pulled from the official Telegram 13.4.6 (74211) installed on the
> test device — for version matching only. Telegram is © Telegram FZ-LLC.

### Build

```bash
# fetch apktool.jar / uber-apk-signer.jar / r8.jar into tools/ (see tools/README.md)
python3 build.py v10-java.apk
python3 build.py v1-noDownloadSpeed.apk --skip DownloadSpeed
```

Pipeline: copy `dec-base/` → overlay `overlay/` → `nop` the skipped `invoke-static` lines in
`Features.runAll()` → `javac` `java/` and D8 it into `classes2.dex` → apktool build → strip old v1
signature files → uber-apk-signer.

### Tested

- Android 16 arm64 (LSPosed, rooted), Telegram 13.4.6 (74211)
- `v10-java.apk`: previously grey/× group images load normally; module log shows
  `n/o/p/q ok, oldChunk=131072 → 512KB/8`; Premium etc. still work.

### Rollback

```bash
adb push apk/orig-tvx.apk /data/local/tmp/tvx.apk
adb shell 'su -c "pm install -r /data/local/tmp/tvx.apk"'
```

### Notes

- Only for Telegram 13.4.6 / 74211 (and Play 74219). Short class names may differ elsewhere.
- Personal fork for research/self-use; no warranty of any effect on account safety.
