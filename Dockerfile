# ---------- Build stage ----------
FROM maven:3.9-eclipse-temurin-17 AS builder
WORKDIR /app

# Copy backend source (context is FreelancerUsingSpringBoot folder)
COPY . /app

# Build with Maven (skip tests for faster build)
RUN mvn clean package -DskipTests

# ---------- Run stage ----------
FROM eclipse-temurin:17-jre-alpine
WORKDIR /app

# Copy the built JAR from builder stage
COPY --from=builder /app/target/freelancer-using-springboot-1.0.0.jar app.jar

# Expose port 8080
EXPOSE 8080

# Run the Spring Boot app
CMD ["java", "-jar", "app.jar"]
