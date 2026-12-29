# Speedway container builds

This image builds both Speedway cartridges in order:

1. [`speedway-32x`](https://github.com/rfritch/speedway-32x) builds the 32X ROM from your `daytona.zip`.
2. [`speedway-genesis-svp`](https://github.com/rfritch/speedway-genesis-svp) uses the 32X build output to build the SVP ROM.

The container clones both repositories when the image is built, then runs `git pull --ff-only` for both each time the container starts.

## Build the image

```sh
podman build -f Containerfile -t speedway:develop .
```

## Run the builds

Place your own MAME `daytona.zip` in the current directory, then run:

```sh
mkdir -p output
podman run --rm \
  -v "$PWD/daytona.zip:/input/daytona.zip:ro" \
  -v "$PWD/output:/output" \
  speedway:develop
```

The host `output/` directory will contain:

- `speedway_32x.32x`
- `speedway_svp.md`

The build stops if the input ZIP or either expected cartridge image is missing. Build output is also kept inside each project directory in the container.

## Optional 32X build arguments

Arguments passed to the container are forwarded to the 32X `build.py` command. For example, to supply a 32X game for the startup block:

```sh
podman run --rm \
  -v "$PWD/daytona.zip:/input/daytona.zip:ro" \
  -v "$PWD/my-game.32x:/input/my-game.32x:ro" \
  -v "$PWD/output:/output" \
  speedway:develop /input/daytona.zip --boot-from /input/my-game.32x
```

The SVP build then runs without command-line arguments and reads the generated 32X project assets.
