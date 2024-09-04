# Use a base image with Java 17
FROM amazoncorretto:17

# Set the working directory
WORKDIR /app

# Copy the JAR file to the container
COPY spring-mvc-thymeleaf-customer-0.0.1-SNAPSHOT.jar app.jar

# Add application yaml file into working directory
ADD application.yml /app


# Expose the port that your Spring Boot application listens on
EXPOSE 8080

# Define the command to run your application
ENTRYPOINT ["sh", "-c", "java -jar app.jar --spring.config.location=application.yml"]