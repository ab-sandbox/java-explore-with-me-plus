FROM maven:3.9-eclipse-temurin-21 AS builder

WORKDIR /build

COPY . .

RUN mvn -B -ntp \
    -pl ewm-main-service \
    -am package \
    -DskipTests

FROM eclipse-temurin:21-jre-alpine AS runtime

RUN apk upgrade --no-cache

WORKDIR /app

RUN addgroup -S app && adduser -S -G app app

COPY --from=builder --chown=app:app \
    /build/ewm-main-service/target/*.jar \
    app.jar

USER app

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]
