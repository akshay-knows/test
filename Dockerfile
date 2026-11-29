# BUILD STAGE
FROM maven:3.9.9-eclipse-temurin-17 AS build

WORKDIR /app

# Copy Maven configuration first for layer caching
COPY pom.xml .

# Download dependencies
RUN mvn -B -ntp dependency:go-offline

# Copy application source
COPY src ./src

# Build executable JAR
RUN mvn -B -ntp clean package -DskipTests


# RUNTIME STAGE
FROM eclipse-temurin:17-jre-jammy

WORKDIR /app

# Create non-root user and group
RUN addgroup --system spring && \
    adduser --system --ingroup spring spring

# Copy executable JAR from build stage
COPY --from=build --chown=spring:spring /app/target/*.jar app.jar

# Run as non-root user
USER spring:spring

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]