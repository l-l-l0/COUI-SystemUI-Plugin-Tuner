#!/usr/bin/env bash
# 手动 APK 流水线（不依赖 Gradle / 网络）
set -e

SRC="/d/WorkBuddy AI/2026-11-06-02-39-00/FluidCloudTuner"
WORK=/c/fct_build
SDK="C:/Users/sakur/AppData/Local/Android/Sdk"
BT="$SDK/build-tools/34.0.0"
PLAT="$SDK/platforms/android-34/android.jar"
JAVA="C:/Users/sakur/.jdks/jbr-17.0.14/bin/java.exe"
JAVAC="C:/Users/sakur/.jdks/jbr-17.0.14/bin/javac.exe"
JAR="C:/Users/sakur/.jdks/jbr-17.0.14/bin/jar.exe"
PY="/c/Users/sakur/.workbuddy/binaries/python/versions/3.13.12/python"
VCODE=114
VNAME=2.13

echo "== 1/7 准备"
rm -rf $WORK/src $WORK/gen $WORK/classes $WORK/stubs_out $WORK/dex $WORK/out
mkdir -p $WORK/{gen,classes,dex,out}
cp -r "$SRC/app/src/main" $WORK/src
cp -r "$SRC/buildsupport/xposed-stubs" $WORK/stubs

"$PY" - <<'PY'
import io
s=io.open('C:/fct_build/src/AndroidManifest.xml',encoding='utf-8').read()
s=s.replace('<manifest xmlns:android="http://schemas.android.com/apk/res/android">',
            '<manifest xmlns:android="http://schemas.android.com/apk/res/android" package="com.panl.hook.plugin.tuner">')
s=s.replace('<application',
            '<uses-sdk android:minSdkVersion="29" android:targetSdkVersion="34" />\n\n    <application',1)
io.open('C:/fct_build/AndroidManifest.xml','w',encoding='utf-8').write(s)
PY

echo "== 2/7 aapt2 compile"
"$BT/aapt2.exe" compile --dir C:/fct_build/src/res -o C:/fct_build/res.zip

echo "== 3/7 aapt2 link"
"$BT/aapt2.exe" link -o C:/fct_build/out/base.apk -I "$PLAT" \
  --manifest C:/fct_build/AndroidManifest.xml --java C:/fct_build/gen \
  --min-sdk-version 29 --target-sdk-version 34 \
  --version-code $VCODE --version-name $VNAME \
  C:/fct_build/res.zip

echo "== 4/7 javac"
cd $WORK
"$JAVAC" -encoding UTF-8 -d stubs_out $(find stubs -name "*.java")
"$JAVAC" -encoding UTF-8 -source 8 -target 8 -nowarn \
  -classpath "$PLAT;stubs_out" -d classes $(find src/java gen -name "*.java")

echo "== 5/7 d8"
cd $WORK/classes && "$JAR" cf ../classes.jar .
cd $WORK && "$JAVA" -cp "$BT/lib/d8.jar" com.android.tools.r8.D8 \
  --lib "$PLAT" --min-api 29 --output C:/fct_build/dex C:/fct_build/classes.jar

echo "== 6/7 打包"
"$PY" - <<'PY'
import zipfile, shutil, os
shutil.copyfile('C:/fct_build/out/base.apk','C:/fct_build/out/unsigned.apk')
z=zipfile.ZipFile('C:/fct_build/out/unsigned.apk','a',zipfile.ZIP_DEFLATED)
z.write('C:/fct_build/dex/classes.dex','classes.dex')
for root, arc in [('C:/fct_build/src/assets','assets'),
                  ('C:/fct_build/src/META-INF','META-INF')]:
    for dp, _, fs in os.walk(root):
        for f in fs:
            full=os.path.join(dp,f)
            rel=os.path.relpath(full, root).replace('\\','/')
            z.write(full, arc + '/' + rel)
z.close()
PY

echo "== 7/7 对齐 + 签名"
cd $WORK/out
"$BT/zipalign.exe" -f -p 4 unsigned.apk aligned.apk
"$JAVA" -jar "$BT/lib/apksigner.jar" sign --ks C:/fct_build/fct.keystore \
  --ks-pass pass:android --key-pass pass:android --ks-key-alias fct \
  --out C:/fct_build/out/COUI-SystemUI-Plugin-Tuner.apk C:/fct_build/out/aligned.apk
cp C:/fct_build/out/COUI-SystemUI-Plugin-Tuner.apk "$SRC/COUI-SystemUI-Plugin-Tuner-$VNAME.apk"
echo "OK -> $SRC/COUI-SystemUI-Plugin-Tuner-$VNAME.apk"
