#!/usr/bin/env bash
# 从源码重建 云盘AI代理·局域网版 APK
#
# 用法:
#   ./build.sh <基础APK路径> <keystore路径> [输出APK路径]
#
# 示例:
#   ./build.sh ./原始.apk ./debug.keystore ./mcloud-proxy-lan.apk
#
# 也可通过环境变量指定工具:
#   APKTOOL_JAR=/path/to/apktool.jar
#   ANDROID_HOME=/path/to/android-sdk   (用于自动定位 zipalign / apksigner)
#   ZIPALIGN=/path/to/zipalign  APKSIGNER=/path/to/apksigner
#
# 说明:
#   - 基础 APK 用于提取 lib/arm64-v8a/ 下的 libnode.so、libc++_shared.so、libnative-lib.so
#     （约 63 MB 第三方二进制，不在本仓库中）
#   - 覆盖安装需使用与已安装版本相同的签名证书
#   - 改动 assets/node/ 下的前端资源后，请递增 assets/node/version.txt

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$ROOT/source/apktool"
BASE_APK="${1:-}"
KEYSTORE="${2:-}"
OUT="${3:-$ROOT/out/mcloud-proxy-lan.apk}"

if [[ -z "$BASE_APK" || -z "$KEYSTORE" ]]; then
  echo "用法: $0 <基础APK路径> <keystore路径> [输出APK路径]" >&2
  exit 1
fi
[[ -f "$BASE_APK" ]] || { echo "找不到基础 APK: $BASE_APK" >&2; exit 1; }
[[ -f "$KEYSTORE" ]] || { echo "找不到 keystore: $KEYSTORE" >&2; exit 1; }
[[ -d "$SRC" ]] || { echo "找不到源码目录: $SRC" >&2; exit 1; }

command -v java >/dev/null || { echo "缺少 java" >&2; exit 1; }
command -v unzip >/dev/null || { echo "缺少 unzip" >&2; exit 1; }

# 定位 apktool.jar
if [[ -z "${APKTOOL_JAR:-}" ]]; then
  APKTOOL_JAR="$(find "$ROOT" /opt /usr/local /root -maxdepth 4 -name 'apktool*.jar' 2>/dev/null | head -n 1 || true)"
fi
[[ -n "${APKTOOL_JAR:-}" && -f "$APKTOOL_JAR" ]] || { echo "请设置 APKTOOL_JAR 指向 apktool.jar" >&2; exit 1; }

# 定位 zipalign / apksigner
find_sdk_tool() {
  local name="$1" var="$2" found=""
  if [[ -n "${!var:-}" ]]; then
    echo "${!var}"; return 0
  fi
  if [[ -n "${ANDROID_HOME:-}" ]]; then
    found="$(find "$ANDROID_HOME/build-tools" -maxdepth 2 -name "$name" -type f 2>/dev/null | sort -V | tail -n 1 || true)"
  fi
  echo "$found"
}
ZIPALIGN="$(find_sdk_tool zipalign ZIPALIGN)"
APKSIGNER="$(find_sdk_tool apksigner APKSIGNER)"
[[ -n "$ZIPALIGN" && -f "$ZIPALIGN" ]] || { echo "找不到 zipalign，请设置 ANDROID_HOME 或 ZIPALIGN" >&2; exit 1; }
[[ -n "$APKSIGNER" && -f "$APKSIGNER" ]] || { echo "找不到 apksigner，请设置 ANDROID_HOME 或 APKSIGNER" >&2; exit 1; }

WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
mkdir -p "$(dirname "$OUT")"

echo "[1/5] 复制 apktool 工程 ..."
cp -a "$SRC" "$WORK/apktool"

echo "[2/5] 从基础 APK 提取 native 库 ..."
mkdir -p "$WORK/apktool/lib/arm64-v8a"
unzip -o -q -j "$BASE_APK" 'lib/arm64-v8a/*.so' -d "$WORK/apktool/lib/arm64-v8a"
[[ -f "$WORK/apktool/lib/arm64-v8a/libnode.so" ]] || { echo "基础 APK 缺少 libnode.so" >&2; exit 1; }

echo "[3/5] 回编译 APK ..."
java -jar "$APKTOOL_JAR" b "$WORK/apktool" -o "$WORK/unsigned.apk"

echo "[4/5] 对齐 ..."
"$ZIPALIGN" -p -f 4 "$WORK/unsigned.apk" "$WORK/aligned.apk"

echo "[5/5] 签名并验证 ..."
SIGN_ARGS=(sign --ks "$KEYSTORE" --out "$OUT")
[[ -n "${KEYSTORE_PASS:-}" ]] && SIGN_ARGS+=(--ks-pass "pass:$KEYSTORE_PASS")
[[ -n "${KEY_ALIAS:-}" ]] && SIGN_ARGS+=(--ks-key-alias "$KEY_ALIAS")
[[ -n "${KEY_PASS:-}" ]] && SIGN_ARGS+=(--key-pass "pass:$KEY_PASS")
"$APKSIGNER" "${SIGN_ARGS[@]}" "$WORK/aligned.apk"
"$APKSIGNER" verify --verbose "$OUT"

echo "完成: $OUT"
