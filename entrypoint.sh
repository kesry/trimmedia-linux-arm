#!/bin/bash -e


/app/rpcbroker/rpcbroker.arm64 &
sleep 1
/app/mediasrv/mediasrv.arm64 &
sleep 1
/app/fnmusic/fnmusic.arm64 &
exec /app/fntv/fntv.arm64
