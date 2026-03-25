# whisper-cli

一鍵將影片或音檔轉成 SRT 字幕，基於 OpenAI Whisper Large-v3 模型。

## 安裝

```bash
git clone <this-repo>
cd whisper-cli
python3 -m venv venv
source venv/bin/activate
pip install openai-whisper
```

首次執行會自動下載 Large-v3 模型（約 3GB），之後快取在 `~/.cache/whisper/`。

## 設定全域指令

```bash
sudo ln -s /Users/j/Documents/Github/whisper-cli/transcribe.sh /usr/local/bin/transcribe
```

設定後可在任何地方直接使用 `transcribe` 指令。

## 用法

```bash
# 自動偵測語言
transcribe video.mp4

# 指定語言（較快）
transcribe video.mp4 zh   # 中文
transcribe video.mp4 en   # 英文
transcribe video.mp4 ja   # 日文
transcribe video.mp4 ko   # 韓文
```

字幕檔（`.srt`）會輸出在與影片相同的資料夾。

## 支援格式

任何 ffmpeg 支援的格式：`mp4` `mkv` `mov` `avi` `mp3` `m4a` `wav` `flac` 等。

## 語言自動偵測說明

不指定語言時，Whisper 會分析音檔前 30 秒來判斷語言，再進行轉錄。
指定語言可跳過偵測步驟，速度略快，結果也更準確。
