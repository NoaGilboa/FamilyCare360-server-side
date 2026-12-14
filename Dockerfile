# Build stage: compile the Spring Boot jar inside the container
FROM eclipse-temurin:21-jdk AS build
WORKDIR /app
COPY . .
RUN sh gradlew bootJar -x test --no-daemon \
    && find build/libs -name '*.jar' ! -name '*-plain.jar' -exec cp {} /app.jar \;

# Run stage
FROM eclipse-temurin:21-jre
COPY --from=build /app.jar /app.jar
EXPOSE 8084
ENTRYPOINT ["java","-jar","/app.jar"]
