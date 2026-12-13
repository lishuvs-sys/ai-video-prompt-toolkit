#!/usr/bin/env bash
# Remove the slow AI motion feel: 1.5x speed + 30fps interpolation + ambient-only audio.
# Usage: ./speed-and-interpolate.sh input.mp4 output.mp4 [speed]
set -euo pipefail
IN="${1:?input required}"; OUT="${2:?output required}"; SPEED="${3:-1.5}"
ffmpeg -y -i "$IN" -f lavfi -i "anoisesrc=color=brown:amplitude=0.015:duration=60" \
  -filter_complex "[0:v]setpts=PTS/${SPEED},minterpolate=fps=30[v]" \
  -map "[v]" -map 1:a -c:v libx264 -pix_fmt yuv420p -c:a aac -shortest "$OUT"
echo "done: $OUT"
