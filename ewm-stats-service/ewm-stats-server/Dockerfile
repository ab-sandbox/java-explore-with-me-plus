FROM maven:3.9-eclipse-temurin-21 AS builder

WORKDIR /build

COPY . .

RUN mvn -B -ntp \
    -pl ewm-stats-service/ewm-stats-server \
    -am package \
    -DskipTests

FROM eclipse-temurin:21-jre-alpine AS runtime

RUN apk upgrade --no-cache

WORKDIR /app

RUN addgroup -S app && adduser -S -G app app

COPY --from=builder --chown=app:app \
    /build/ewm-stats-service/ewm-stats-server/target/*.jar \
    app.jar

USER app

EXPOSE 9090

ENTRYPOINT ["java", "-jar", "app.jar"]
