FROM eclipse-temurin:25-jre-alpine

WORKDIR /data

COPY . /app

COPY --chmod=755  server.jar /app/server.jar

COPY --chmod=755  entrypoint.sh /entrypoint.sh

EXPOSE 25565/tcp



ENTRYPOINT ["/entrypoint.sh"]

CMD ["nogui"]