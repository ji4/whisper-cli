#!/bin/bash
# 用法: transcribe <檔案> [語言]
# 範例: transcribe video.mp4
#       transcribe video.mp4 zh
#       transcribe video.mp4 en
#
# 語言代碼: zh 中文 / en 英文 / ja 日文 / ko 韓文 / auto 自動偵測（預設）

FILE="$1"
LANG="${2:-auto}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ -z "$FILE" ]; then
  echo "用法: transcribe <檔案> [語言]"
  echo ""
  echo "語言代碼範例:"
  echo "  auto  自動偵測（預設）"
  echo "  zh    中文"
  echo "  en    英文"
  echo "  ja    日文"
  echo "  ko    韓文"
  exit 1
fi

if [ ! -f "$FILE" ]; then
  echo "找不到檔案: $FILE"
  exit 1
fi

FILE="$(cd "$(dirname "$FILE")" && pwd)/$(basename "$FILE")"
OUTPUT_DIR="$(dirname "$FILE")"

source "$SCRIPT_DIR/venv/bin/activate"

echo "轉錄中: $(basename "$FILE")"
echo "語言: $LANG"
echo "輸出位置: $OUTPUT_DIR"
echo ""

if [ "$LANG" = "auto" ]; then
  whisper "$FILE" --model large-v3 --output_format srt --output_dir "$OUTPUT_DIR"
else
  whisper "$FILE" --model large-v3 --language "$LANG" --output_format srt --output_dir "$OUTPUT_DIR"
fi

echo ""
echo "完成: $OUTPUT_DIR/$(basename "${FILE%.*}").srt"
