#!/usr/bin/env bash
# Extract frames for QA review: check hands, face coverage, feet, first-frame continuity.
# Usage: ./contact-sheet.sh input.mp4 [fps]
set -euo pipefail
IN="${1:?input required}"; FPS="${2:-2}"
mkdir -p frames
ffmpeg -y -i "$IN" -vf "fps=${FPS},scale=360:-1,tile=4x4" frames/sheet-%02d.jpg
echo "frames written to frames/"
