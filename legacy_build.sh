#!/data/data/com.termux/files/usr/bin/bash
# 传思眼镜管理端 (com.trans.glass) 构建脚本：aapt2 -> javac -> d8 -> 签名
set -e

PROJ="$HOME/transglass"
ANDROID="$PROJ/android"
SDK="$HOME/android-sdk/platforms/android-34/android.jar"
KEYSTORE="$HOME/dev.keystore"
OUT="$ANDROID/build"

rm -rf "$OUT"
mkdir -p "$OUT/classes" "$OUT/dex" "$OUT/gen"

echo "[1/6] aapt2 编译资源..."
aapt2 compile --dir "$ANDROID/res" -o "$OUT/res.zip"

echo "[2/6] 链接资源并生成 R.java..."
aapt2 link -o "$OUT/app-unsigned.apk" \
    -I "$SDK" \
    --manifest "$ANDROID/AndroidManifest.xml" \
    --min-sdk-version 26 \
    --target-sdk-version 34 \
    --version-code 2 \
    --version-name 0.2 \
    --java "$OUT/gen" \
    "$OUT/res.zip"

echo "[3/6] javac 编译..."
javac -source 8 -target 8 -bootclasspath "$SDK" \
    -d "$OUT/classes" \
    $(find "$ANDROID/src" "$OUT/gen" -name "*.java")

echo "[4/6] d8 转 DEX..."
d8 --release --lib "$SDK" \
    --min-api 26 \
    --output "$OUT/dex" \
    $(find "$OUT/classes" -name "*.class")

echo "[5/6] 加入 classes.dex..."
cd "$OUT"
zip -q -j app-unsigned.apk dex/classes.dex

echo "[6/6] apksigner 签名..."
apksigner sign --ks "$KEYSTORE" \
    --ks-pass pass:androiddev \
    --key-pass pass:androiddev \
    --out "$OUT/transglass.apk" \
    "$OUT/app-unsigned.apk"

echo ""
echo "构建成功: $OUT/transglass.apk"
echo "安装: termux-open $OUT/transglass.apk"
