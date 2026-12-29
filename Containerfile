FROM debian:trixie-slim

ENV DEBIAN_FRONTEND=noninteractive \
    PROJECT_DIR_32X=/opt/speedway-32x \
    PROJECT_DIR_SVP=/opt/speedway-genesis-svp \
    DAYTONA_ZIP=/input/daytona.zip \
    PATH="/usr/local/bin:${PATH}"

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        gcc \
        libc6-dev \
        gcc-m68k-linux-gnu \
        gcc-sh-elf \
        git \
        binutils-m68k-linux-gnu \
        binutils-sh-elf \
        make \
        python3 \
        python3-numpy \
        python3-pil \
        python3-numba \
        util-linux \
    && ln -s /usr/bin/m68k-linux-gnu-objcopy /usr/local/bin/m68k-elf-objcopy \
    && rm -rf /var/lib/apt/lists/*

RUN git clone --depth 1 https://github.com/rfritch/speedway-32x.git "$PROJECT_DIR_32X" \
    && git clone --depth 1 https://github.com/rfritch/speedway-genesis-svp.git "$PROJECT_DIR_SVP" \
    && mkdir -p "$PROJECT_DIR_32X/output" "$PROJECT_DIR_SVP/output" /input /output

COPY entrypoint /usr/local/bin/entrypoint
COPY m68k-elf-gcc /usr/local/bin/m68k-elf-gcc
COPY sh-elf-gcc /usr/local/bin/sh-elf-gcc
RUN chmod +x /usr/local/bin/entrypoint \
    /usr/local/bin/m68k-elf-gcc \
    /usr/local/bin/sh-elf-gcc

WORKDIR /opt/speedway-32x
ENTRYPOINT ["/usr/local/bin/entrypoint"]
