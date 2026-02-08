FROM eclipse-temurin:11-jre-jammy

WORKDIR /app

RUN apt-get update \
 && apt-get install -y --no-install-recommends default-mysql-client \
 && rm -rf /var/lib/apt/lists/*

COPY reference-api-webapp/target/hspc-reference-api-webapp-*.jar app.jar

ENV JAVA_OPTS="-Xmx1536m -Djava.security.egd=file:/dev/./urandom"

ENTRYPOINT ["sh","-c","java $JAVA_OPTS -jar app.jar"]

