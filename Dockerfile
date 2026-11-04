# ============================================================
# 阶段一：构建阶段（builder）
# ============================================================
FROM debian:13 AS builder

# 避免 apt 安装时交互式提示
ENV DEBIAN_FRONTEND=noninteractive

# 安装构建所需的基础工具：
# - build-essential: 提供 gcc、g++、make 等编译工具链
# - ca-certificates:  证书，便于下载依赖
# - curl / wget:      下载 Go 安装包
# - git:              go mod 拉取私有/公开仓库依赖
# - tar / xz-utils:   解压 Go 压缩包
RUN echo "deb http://deb.debian.org/debian bookworm-backports main" >> /etc/apt/sources.list && apt-get update && apt-get install -y --no-install-recommends \
        build-essential \
        ca-certificates \
        curl \
        git \
        tar \
        gcc \
        xz-utils \
        upx-ucl \
        libpixman-1-0 \
        libxcb-shm0 \
        libxcb1 \
        libxcb-render0 \
        libxrender1 \
        libx11-6 \
        libxext6 \
        libbluray2 \
        libcairo2 \
        libdrm2 \
        libmp3lame0 \
        libmpg123-0t64 \
        libnuma1 \
        libogg0 \
        libopenmpt0t64 \
        libopus0 \
        zip \
        unzip \
        sqlite3 wget libc6 libzmq5 \
    && rm -rf /var/lib/apt/lists/*

# 安装 Go（请按需修改版本号）
ARG GO_VERSION=1.26.3
ARG TARGETARCH=arm64
RUN curl -fsSL "https://go.dev/dl/go${GO_VERSION}.linux-${TARGETARCH}.tar.gz" -o /tmp/go.tar.gz \
    && tar -C /usr/local -xzf /tmp/go.tar.gz \
    && rm /tmp/go.tar.gz
ENV PATH="/usr/local/go/bin:${PATH}"

# 可选：配置 Go 模块代理（国内加速）
ENV GOPROXY=https://goproxy.cn,direct
ENV GO111MODULE=on

# 设置工作目录
WORKDIR /src

# 拷贝全部源码
COPY . .

# 使用 make 构建
RUN make && mkdir -p /out/fnmusic /out/fntv /out/mediasrv /out/rpcbroker \
    && tar xzvf /src/out/fnmusic.tgz -C /out/fnmusic \
    && tar xzvf /src/out/fntv.tgz -C /out/fntv \
    && tar xzvf /src/out/mediasrv.tgz -C /out/mediasrv \
    && tar xzvf /src/out/rpcbroker.tgz -C /out/rpcbroker

# ============================================================
# 阶段二：运行阶段（runtime）
# ============================================================
FROM debian:13-slim

ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=Asia/Shanghai
ENV PROXY_PREFIX=https://gh-proxy.com

# 运行期依赖（按需保留，如时区、证书）
RUN apt-get update && apt-get install -y --no-install-recommends \
        ca-certificates \
        tzdata \
        unzip \
        libxcb1 \
        libx11-6 \
        libxext6 \
    && rm -rf /var/lib/apt/lists/* \
    && mkdir -p /usr/trim/etc

WORKDIR /app

# 从构建阶段拷贝产物
COPY --from=builder /out/fnmusic /app/fnmusic
COPY --from=builder /out/fntv /app/fntv
COPY --from=builder /out/mediasrv /app/mediasrv
COPY --from=builder /out/rpcbroker /app/rpcbroker
COPY --from=builder /src/entrypoint.sh /app/entrypoint.sh

RUN cd /app/fnmusic && chmod +x install.sh && bash install.sh \
    && cd /app/fntv && chmod +x install.sh && bash install.sh \
    && cd /app/mediasrv && chmod +x install.sh && bash install.sh \
    && chmod 0755 /app/entrypoint.sh && apt autoremove unzip --purge -y

EXPOSE 8005
EXPOSE 8007

ENTRYPOINT ["/app/entrypoint.sh"]