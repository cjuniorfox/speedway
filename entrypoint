#!/bin/sh
set -eu

PROJECT_DIR="${PROJECT_DIR:-/opt/speedway-32x}"
OUTPUT_DIR="${OUTPUT_DIR:-/output}"

printf '%s\n' 'Updating the project from origin...'
git -C "$PROJECT_DIR" pull --ff-only

if [ "$#" -eq 0 ]; then
    DAYTONA_ZIP="${DAYTONA_ZIP:-/input/daytona.zip}"
    set -- "$DAYTONA_ZIP"
fi

if [ ! -f "$1" ]; then
    printf >&2 'Error: daytona.zip was not found at %s. Mount it at /input/daytona.zip or pass its container path as the first argument.\n' "$1"
    exit 2
fi

mkdir -p "$OUTPUT_DIR"
if mountpoint -q "$OUTPUT_DIR"; then
    printf 'Output directory is mounted: %s\n' "$OUTPUT_DIR"
else
    printf >&2 'Warning: %s is not a mount; build output will remain in the container.\n' "$OUTPUT_DIR"
fi

cd "$PROJECT_DIR"
python3 build.py "$@"
cp "$PROJECT_DIR/output/speedway_32x.32x" "$OUTPUT_DIR/speedway_32x.32x"
printf 'Copied cartridge image to %s/speedway_32x.32x\n' "$OUTPUT_DIR"
