#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
bin_dir=${1:-"${script_dir}"}
image=${2:-parameters.pimg}

"${bin_dir}/ch17_weather_device" \
    --image "${image}" \
    --set-reporting-ms 2500 \
    --set-temperature-limit 55 \
    --set-operating-mode service \
    --save

"${bin_dir}/ch17_image_inspector" "${image}"
"${bin_dir}/ch17_weather_device" --image "${image}"
