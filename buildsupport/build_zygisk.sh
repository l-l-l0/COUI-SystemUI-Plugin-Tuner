#!/usr/bin/env bash
# Zygisk 变体构建：payload.dex + fctzygisk.so + 双格式包（APK / Magisk 模块）
set -e

SRC="/d/WorkBuddy AI/2026-11-06-02-39-00/FluidCloudTuner"
WORK=/c/fct_zyg_build
SDK="C:/Users/sakur/AppData/Local/Android/Sdk"
BT="$SDK/build-tools/34.0.0"
PLAT="$SDK/platforms/android-34/android.jar"
NDK="$SDK/ndk/29.0.14206865"
CMAKE="$SDK/cmake/3.31.6/bin/cmake.exe"
NINJA="$SDK/cmake/3.31.6/bin/ninja.exe"
JAVA="C:/Users/sakur/.jdks/jbr-17.0.14/bin/java.exe"
JAVAC="C:/Users/sakur/.jdks/jbr-17.0.14/bin/javac.exe"
JAR="C:/Users/sakur/.jdks/jbr-17.0.14/bin/jar.exe"
PY="/c/Users/sakur/.workbuddy/binaries/python/versions/3.13.12/python"
VNAME="${VNAME:-2.09}"
VCODE="${VCODE:-110}"

echo "== 1/5 payload dex"
rm -rf $WORK/payload $WORK/cmake $WORK/zip
mkdir -p $WORK/payload/classes
find "$SRC/zygisk/java" -name "*.java" | while IFS= read -r f; do cygpath -m "$f"; done \
    | sed 's/.*/"&"/' > $WORK/payload/sources.txt
CLASSES=$(cygpath -m $WORK/payload/classes)
"$JAVAC" -encoding UTF-8 -source 8 -target 8 -nowarn -classpath "$PLAT" \
    -d "$CLASSES" @$(cygpath -m $WORK/payload/sources.txt)
"$JAR" cf "$(cygpath -m $WORK/payload/payload.jar)" -C "$CLASSES" .
"$JAVA" -cp "$BT/lib/d8.jar" com.android.tools.r8.D8 \
    --min-api 29 --lib "$PLAT" --output "$(cygpath -m $WORK/payload)" "$(cygpath -m $WORK/payload/payload.jar)"
ls -la $WORK/payload/classes.dex

echo "== 2/5 native"
"$CMAKE" -S "$SRC/zygisk" -B $WORK/cmake -G Ninja -DCMAKE_MAKE_PROGRAM="$NINJA" \
    -DCMAKE_TOOLCHAIN_FILE="$NDK/build/cmake/android.toolchain.cmake" \
    -DANDROID_ABI=arm64-v8a -DANDROID_PLATFORM=android-29 \
    -DCMAKE_BUILD_TYPE=Release \
    -DLSPLANT_DIR="$SRC/.zygisk_deps" \
    -DSHADOWHOOK_SO="$SRC/.zygisk_deps/libshadowhook.so" \
    -DPAYLOAD_DEX=$WORK/payload/classes.dex >/dev/null
"$NINJA" -C $WORK/cmake

echo "== 3/5 模块目录"
mkdir -p $WORK/zip/zygisk
STRIP="$NDK/toolchains/llvm/prebuilt/windows-x86_64/bin/llvm-strip.exe"
cp $WORK/cmake/libfctzygisk.so $WORK/zip/zygisk/arm64-v8a.so
"$STRIP" --strip-unneeded $WORK/zip/zygisk/arm64-v8a.so
cp "$SRC/zygisk/module.prop" $WORK/zip/module.prop
sed -i "s/^version=.*/version=$VNAME/; s/^versionCode=.*/versionCode=$VCODE/" $WORK/zip/module.prop
ls -la $WORK/zip/zygisk

echo "== 4/5 打双格式包"
cp "$SRC/FluidCloudTuner-$VNAME.apk" $WORK/dual.apk
"$PY" - <<PY
import zipfile
z = zipfile.ZipFile(r'C:/fct_zyg_build/dual.apk', 'a', zipfile.ZIP_DEFLATED)
z.write(r'C:/fct_zyg_build/zip/module.prop', 'module.prop')
z.write(r'C:/fct_zyg_build/zip/zygisk/arm64-v8a.so', 'zygisk/arm64-v8a.so')
z.close()
PY
cd $WORK && "$BT/zipalign.exe" -f -p 4 dual.apk aligned.apk
"$JAVA" -jar "$BT/lib/apksigner.jar" sign --ks C:/fct_build/fct.keystore \
    --ks-pass pass:android --key-pass pass:android --ks-key-alias fct \
    --out "$SRC/FluidCloudTuner-$VNAME-dual.apk" $WORK/aligned.apk

cp "$SRC/FluidCloudTuner-$VNAME-dual.apk" "$SRC/FluidCloudTuner-$VNAME-zygisk.zip"

echo "== 5/5 完成"
ls -la "$SRC/FluidCloudTuner-$VNAME-dual.apk" "$SRC/FluidCloudTuner-$VNAME-zygisk.zip"
echo "拷成 .zip 即可刷入 Magisk / KernelSU"
