# Minecraft Server

## Table of Contents

- [Description](#description)
- [Prerequisites](#prerequisites)
- [Quickstart](#quickstart)
- [Usage](#usage)

## Description

This repository contains the means to create a fully functioning minecraft server using containerization. The world data is persistent so the container can be rebuilt anytime when needed and automatically recovers from crashes.

## Prerequisites

Docker Engine needs to be installed and running

## Quickstart

1. Clone the repository

```bash
git clone https://github.com/Belsamor/minecraft-server.git
```

2. Copy the 'example.env' file as '.env' and adjust it. 'EULA' must be set to 'true' for the server to be able to run

```bash
cp example.env .env
```

3. Build and start the container

```bash
docker compose up -d --build
```

The server is now up and running. You can connect to it via (Your IP):8888

## Usage

In the '.env' file you can change the 'HOST_PORT' which you use for connecting to the server. (Default 8888)
in the 'entrypoint.sh' file you can change the numerical values to increase or dicrease the available RAM. 
    
```
exec java -Xms1024M -Xmx1024M -jar /app/server.jar "$@"
```

Min RAM is set by Xms####M. 
Max RAM is set by Xmx####M.
