# Adds the pitch video to the site, then commits and pushes (Windows PowerShell).
#   .\add-pitch.ps1 my_pitch.mp4
#   .\add-pitch.ps1 "https://youtu.be/XXXXXXXXXXX"
param([Parameter(Mandatory = $true)][string]$Source)
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

function Set-PitchVideo([string]$Value) {
  $cfg = Get-Content "config.js" -Raw -Encoding UTF8
  if ($cfg -notmatch 'pitchVideo:\s*"[^"]*"') { throw "pitchVideo not found in config.js" }
  $escaped = $Value.Replace('\', '\\').Replace('"', '\"')
  $cfg = [regex]::Replace($cfg, 'pitchVideo:\s*"[^"]*"', "pitchVideo: `"$escaped`"")
  [System.IO.File]::WriteAllText((Join-Path $PSScriptRoot "config.js"), $cfg, (New-Object System.Text.UTF8Encoding($false)))
}

if ($Source -match '^https?://') {
  if ($Source -notmatch 'youtu\.be/|youtube\.com/') { throw "This does not look like a YouTube link." }
  Set-PitchVideo $Source
  git add config.js
  $msg = "Add pitch video (YouTube link)"
} else {
  if (-not (Test-Path $Source)) { throw "File not found: $Source" }
  if (-not (Get-Command ffmpeg -ErrorAction SilentlyContinue)) { throw "ffmpeg is required: winget install ffmpeg" }
  New-Item -ItemType Directory -Force -Path "assets/video" | Out-Null
  $out = "assets/video/pitch.mp4"
  Write-Host "Compressing to H.264 720p..."
  ffmpeg -y -loglevel error -stats -i $Source -vf "scale=-2:'min(720,ih)'" -c:v libx264 -preset slow -crf 26 -pix_fmt yuv420p -c:a aac -b:a 128k -movflags +faststart $out
  $size = [math]::Floor((Get-Item $out).Length / 1MB)
  if ($size -ge 90) {
    $dur = [math]::Floor([double](ffprobe -v error -show_entries format=duration -of csv=p=0 $out))
    $vbr = [math]::Floor(85 * 8 * 1024 / $dur - 128)
    Write-Host "Still $size MB, second pass at $vbr kbit/s..."
    ffmpeg -y -loglevel error -stats -i $Source -vf "scale=-2:'min(720,ih)'" -c:v libx264 -preset slow -b:v "$($vbr)k" -maxrate "$($vbr)k" -bufsize "$($vbr*2)k" -pix_fmt yuv420p -c:a aac -b:a 128k -movflags +faststart $out
    $size = [math]::Floor((Get-Item $out).Length / 1MB)
  }
  Write-Host "Video ready: $out ($size MB)"
  if ($size -ge 90) { throw "Video is still over 90 MB: upload it to YouTube (unlisted) instead." }
  Set-PitchVideo $out
  git add config.js $out
  $msg = "Add pitch video (mp4)"
}
git commit -m $msg
git push
Write-Host "Done. GitHub Pages will update in 1-2 minutes."
