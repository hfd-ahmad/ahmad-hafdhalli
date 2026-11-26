#!/usr/bin/env bash
# Adds the pitch video to the site, then commits and pushes.
#   ./add-pitch.sh my_pitch.mp4                      -> compress (H.264, 720p, < 90 MB), copy, update config.js
#   ./add-pitch.sh "https://youtu.be/XXXXXXXXXXX"   -> unlisted YouTube link, update config.js
set -euo pipefail
cd "$(dirname "$0")"
SRC="${1:-}"
[ -n "$SRC" ] || { echo "Usage: ./add-pitch.sh <video.mp4 | YouTube link>"; exit 1; }

set_config() { # replace the value of pitchVideo in config.js
  VAL="$1" node -e '
    const fs=require("fs"); let s=fs.readFileSync("config.js","utf8");
    const v=JSON.stringify(process.env.VAL);
    if(!/pitchVideo:\s*"[^"]*"/.test(s)) { console.error("pitchVideo not found in config.js"); process.exit(1); }
    s=s.replace(/pitchVideo:\s*"[^"]*"/, "pitchVideo: "+v); fs.writeFileSync("config.js",s);'
}

if [[ "$SRC" =~ ^https?:// ]]; then
  [[ "$SRC" =~ (youtu\.be/|youtube\.com/) ]] || { echo "This does not look like a YouTube link."; exit 1; }
  set_config "$SRC"
  git add config.js
  MSG="Add pitch video (YouTube link)"
else
  [ -f "$SRC" ] || { echo "File not found: $SRC"; exit 1; }
  command -v ffmpeg >/dev/null || { echo "ffmpeg is required (https://ffmpeg.org/download.html)"; exit 1; }
  mkdir -p assets/video
  OUT="assets/video/pitch.mp4"
  echo "Compressing to H.264 720p..."
  ffmpeg -y -loglevel error -stats -i "$SRC" -vf "scale=-2:'min(720,ih)'" -c:v libx264 -preset slow -crf 26 \
         -pix_fmt yuv420p -c:a aac -b:a 128k -movflags +faststart "$OUT"
  SIZE=$(( $(wc -c < "$OUT") / 1048576 ))
  if [ "$SIZE" -ge 90 ]; then
    DUR=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$OUT" | cut -d. -f1)
    VBR=$(( 85 * 8 * 1024 / DUR - 128 ))   # kbit/s for about 85 MB
    echo "Still ${SIZE} MB, second pass at ${VBR} kbit/s..."
    ffmpeg -y -loglevel error -stats -i "$SRC" -vf "scale=-2:'min(720,ih)'" -c:v libx264 -preset slow -b:v "${VBR}k" \
           -maxrate "${VBR}k" -bufsize "$((VBR*2))k" -pix_fmt yuv420p -c:a aac -b:a 128k -movflags +faststart "$OUT"
    SIZE=$(( $(wc -c < "$OUT") / 1048576 ))
  fi
  echo "Video ready: $OUT (${SIZE} MB)"
  [ "$SIZE" -lt 90 ] || { echo "Video is still over 90 MB: upload it to YouTube (unlisted) instead."; exit 1; }
  set_config "$OUT"
  git add config.js "$OUT"
  MSG="Add pitch video (mp4)"
fi

git commit -m "$MSG"
git push
echo "Done. GitHub Pages will update in 1-2 minutes."
