# Build tools

`build.py` expects these three jars in this directory (`tools/`). They are not committed
(too large); download them yourself:

| File | Version used | Where |
|---|---|---|
| `apktool.jar` | 2.11.1 | https://github.com/iBotPeaches/Apktool/releases/download/v2.11.1/apktool_2.11.1.jar |
| `uber-apk-signer.jar` | 1.3.0 | https://github.com/patrickfav/uber-apk-signer/releases/download/v1.3.0/uber-apk-signer-1.3.0.jar |
| `r8.jar` | any recent (D8) | https://repo1.maven.org/maven2/com/android/tools/r8/ (e.g. `r8-9.7.0-alpha02.jar`), or `lib/d8.jar` from Android build-tools |

Requirements: JDK 17+ (`javac`, `java`), Python 3.

```bash
curl -L -o tools/apktool.jar https://github.com/iBotPeaches/Apktool/releases/download/v2.11.1/apktool_2.11.1.jar
curl -L -o tools/uber-apk-signer.jar https://github.com/patrickfav/uber-apk-signer/releases/download/v1.3.0/uber-apk-signer-1.3.0.jar
curl -L -o tools/r8.jar https://repo1.maven.org/maven2/com/android/tools/r8/9.7.0-alpha02/r8-9.7.0-alpha02.jar
python3 build.py apk/rebuilt.apk
```
