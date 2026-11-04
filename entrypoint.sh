#!/bin/bash -e

# 伪装飞牛系统服务
/app/rpcbroker/rpcbroker.arm64 &
sleep 1

# 媒体扫描
/app/mediasrv/mediasrv.arm64 &
sleep 1

# 飞牛音乐
/app/fnmusic/fnmusic.arm64 &

# 飞牛影视
exec /app/fntv/fntv.arm64
