#!/bin/sh
set -eu

if [ "${EULA}" != "true" ]; then
    echo "EULA not accepted. Set EULA=true in the .env file to accept the Minecraft EULA."
    exit 1
fi
echo "eula=true" > /data/eula.txt

exec java -Xmx1024M -Xms1024M -jar /app/server.jar "$@"