#!/bin/bash -e

set -xeuo pipefail

cd "$(dirname "$0")"

# 颜色输出
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'
NEED_EXTENDS="false"


info()  { echo -e "${GREEN}[INFO]${NC} $*"; }
warn()  { echo -e "${YELLOW}[WARN]${NC} $*"; }
error() { echo -e "${RED}[ERROR]${NC} $*" >&2; }


PROXY_PREFIX="${PROXY_PREFIX:-}"
if [ -z "${PROXY_PREFIX}" ]; then
    PROXY_PREFIX=""
else
    PROXY_PREFIX="${PROXY_PREFIX%/}/"
fi

VERSION="${VERSION:-}"
if [ -z "${VERSION}" ]; then
    echo "未设置VERSION环境变量"
    exit 1
fi

# 下载 trim.music.tar.gz（服务本体，含 trim-music、static、sqlite*.sql 等）
if [ ! -d "trim.music" ]; then
    rm -rf trim.music.tar.gz
    wget -4 "${PROXY_PREFIX}https://github.com/kesry/trimmedia-linux-arm/releases/download/${VERSION}/trim.music.tar.gz"
    tar xzvf trim.music.tar.gz
    rm trim.music.tar.gz
fi

chmod +x fnmusic.arm64

info "依赖安装完成 ✅"
