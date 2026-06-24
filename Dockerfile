# Base image
ARG VARIANT=bookworm-slim
FROM debian:${VARIANT}
ENV DEBIAN_FRONTEND=noninteractive
ENV LC_ALL=C.UTF-8
ENV LANG=C.UTF-8
ENV TZ=Asia/Shanghai

# Arguments
#ARG CONTAINER_USER=esp
#ARG CONTAINER_GROUP=esp
ARG ESP_BOARD=all
ARG GITHUB_TOKEN
ARG XTENSA_VERSION=latest 

# Install dependencies
RUN apt-get update \
    && apt-get install -y git net-tools wget telnet curl gcc clang ninja-build zip unzip libudev-dev tar xz-utils \
    libusb-1.0-0 libssl-dev pkg-config python3 python3-pip python3-venv libpython3-all-dev python3-virtualenv\
    && apt-get clean -y && rm -rf /var/lib/apt/lists/* /tmp/library-scripts

USER root 
WORKDIR /root

RUN  mkdir vscode
COPY ./vscode/* /root/vscode/


# Install rustup
RUN curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- \
    --default-toolchain none -y --profile minimal

# Update envs
ENV PATH=${PATH}:/root/.cargo/bin

# Install extra crates
RUN ARCH=$(/root/.cargo/bin/rustup show | grep "Default host" | sed -e 's/.* //') && \
    curl -L "https://github.com/esp-rs/espup/releases/latest/download/espup-${ARCH}" -o "/root/.cargo/bin/espup" && \
    chmod u+x "/root/.cargo/bin/espup" && \
    curl -L "https://github.com/esp-rs/embuild/releases/latest/download/ldproxy-${ARCH}.zip" -o "/root/.cargo/bin/ldproxy.zip" && \
    unzip "/root/.cargo/bin/ldproxy.zip" -d "/root/.cargo/bin/" && \
    rm "/root/.cargo/bin/ldproxy.zip" && \
    chmod u+x "/root/.cargo/bin/ldproxy" && \
    curl -L "https://github.com/esp-rs/espflash/releases/latest/download/cargo-espflash-${ARCH}.zip" -o "/root/.cargo/bin/cargo-espflash.zip" && \
    unzip "/root/.cargo/bin/cargo-espflash.zip" -d "/root/.cargo/bin/" && \
    rm "/root/.cargo/bin/cargo-espflash.zip" && \
    chmod u+x "/root/.cargo/bin/cargo-espflash" && \
    curl -L "https://github.com/esp-rs/espflash/releases/latest/download/espflash-${ARCH}.zip" -o "/root/.cargo/bin/espflash.zip" && \
    unzip "/root/.cargo/bin/espflash.zip" -d "/root/.cargo/bin/" && \
    rm "/root/.cargo/bin/espflash.zip" && \
    chmod u+x "/root/.cargo/bin/espflash" && \
    curl -L "https://github.com/esp-rs/esp-web-flash-server/releases/latest/download/web-flash-${ARCH}.zip" -o "/root/.cargo/bin/web-flash.zip" && \
    unzip "/root/.cargo/bin/web-flash.zip" -d "/root/.cargo/bin/" && \
    rm "/root/.cargo/bin/web-flash.zip" && \
    chmod u+x "/root/.cargo/bin/web-flash"

# Install Rust toolchain for our ESP_BOARD
RUN if [ -n "${GITHUB_TOKEN}" ]; then export GITHUB_TOKEN=${GITHUB_TOKEN}; fi && \
    version="" && \
    if [ "${XTENSA_VERSION}" != "latest" ];then version="--toolchain-version ${XTENSA_VERSION}"; fi && \
    /root/.cargo/bin/espup install\
    --targets "${ESP_BOARD}" \
    --log-level debug \
    --export-file /root/export-esp.sh \
    $version

# Activate ESP environment
RUN echo "source /root/export-esp.sh" >> ~/.bashrc

# Set default toolchain
RUN if [ "${ESP_BOARD}" = "all" ] || echo "$ESP_BOARD" | grep -q "esp32c" || echo "$ESP_BOARD" | grep -q "esp32h"; then \
    rustup default nightly; \
    rustup component add rustfmt ; \
    else \
    rustup default esp; \
    fi

RUN ln -sf /usr/share/zoneinfo/Asia/Shanghai /etc/localtime
RUN cargo install cargo-generate
RUN echo "export USER=esp" >> ~/.bashrc
#RUN cargo generate esp-rs/esp-template

CMD [ "/bin/bash" ]