# Base Image
FROM openjdk:17-jdk-alpine

# Set Working Directory in the image
WORKDIR /app

# Expose Application Port
EXPOSE 8080

# Copy Maven Wrapper & POM first to leverage Docker layer cache
COPY .mvn/ .mvn
COPY mvnw pom.xml ./

# Make wrapper executable and pre-download dependencies
RUN chmod +x mvnw && ./mvnw dependency:go-offline

# Copy the application source code
COPY src ./src

# Start the application (dev-friendly run)
CMD ["./mvnw", "spring-boot:run"]
