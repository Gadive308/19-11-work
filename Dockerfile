# Build stage
FROM eclipse-temurin:17-jdk AS builder
WORKDIR /app

# Copy source code
COPY . .

# Build ứng dụng bằng Maven Wrapper
RUN ./mvnw clean package -DskipTests

# Run stage
FROM eclipse-temurin:17-jre
WORKDIR /app

# Copy file JAR output từ stage build
COPY --from=builder /app/target/*.jar app.jar

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]
