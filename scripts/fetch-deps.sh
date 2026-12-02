#!/usr/bin/env bash
# Puts every file the app needs to run offline into app/. Only downloads what is missing, so it is safe to re-run.
#   bash scripts/fetch-deps.sh          download anything missing
#   bash scripts/fetch-deps.sh --check  fail if anything is missing (used before packing a release)
set -euo pipefail
cd "$(dirname "$0")/../app"

MP=https://cdn.jsdelivr.net/npm/@mediapipe/tasks-vision@0.10.14
MODELS=https://storage.googleapis.com/mediapipe-models
DEPS=(   # path in app/                                     source (pinned versions)
  "lib/qrcode.min.js                                  https://cdn.jsdelivr.net/npm/qrcode-generator@1.4.4/qrcode.js"
  "lib/xlsx.full.min.js                               https://cdn.sheetjs.com/xlsx-0.20.3/package/dist/xlsx.full.min.js"
  "lib/mediapipe/vision_bundle.mjs                    $MP/vision_bundle.mjs"
  "lib/mediapipe/wasm/vision_wasm_internal.js         $MP/wasm/vision_wasm_internal.js"
  "lib/mediapipe/wasm/vision_wasm_internal.wasm       $MP/wasm/vision_wasm_internal.wasm"
  "lib/mediapipe/wasm/vision_wasm_nosimd_internal.js   $MP/wasm/vision_wasm_nosimd_internal.js"
  "lib/mediapipe/wasm/vision_wasm_nosimd_internal.wasm $MP/wasm/vision_wasm_nosimd_internal.wasm"
  "models/selfie_segmenter.tflite                     $MODELS/image_segmenter/selfie_segmenter/float16/latest/selfie_segmenter.tflite"
  "models/blaze_face_short_range.tflite               $MODELS/face_detector/blaze_face_short_range/float16/latest/blaze_face_short_range.tflite"
)

missing=0
for d in "${DEPS[@]}"; do
  read -r path url <<< "$d"
  [ -s "$path" ] && continue
  if [ "${1:-}" = "--check" ]; then echo "MISSING: app/$path"; missing=1; continue; fi
  echo "Downloading app/$path"
  mkdir -p "$(dirname "$path")"
  curl -fsSL --retry 3 -o "$path.part" "$url"
  mv "$path.part" "$path"
done
[ "$missing" = 0 ] && echo "All offline dependencies are present." || exit 1
