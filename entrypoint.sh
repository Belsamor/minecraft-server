#!/bin/sh
set -eu

if [ "${EULA}" != "true" ]; then
    echo "EULA not accepted. Set EULA=true in the .env file to accept the Minecraft EULA."
    exit 1
fi
echo "eula=true" > /data/eula.txt

exec java -Xms1024M -Xmx1024M -jar /app/server.jar "$@"