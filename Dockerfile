# Multi-stage build for Java Maven application
FROM maven:3.8.6-openjdk-11 AS build

# Set working directory
WORKDIR /app

# Copy pom.xml and download dependencies
COPY pom.xml .
RUN mvn dependency:go-offline

# Copy source code and build application
COPY . .
RUN mvn clean package -DskipTests

# Runtime stage with Tomcat
FROM tomcat:9.0-jdk11

# Remove default webapps
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy the built war file from build stage
COPY --from=build /app/target/survey-app.war /usr/local/tomcat/webapps/ROOT.war

# Expose port (Render uses PORT environment variable)
EXPOSE $PORT

# Set port from environment variable for Render deployment
ENV CATALINA_OPTS="-Dserver.port=$PORT"

# Start Tomcat
CMD sh -c 'exec catalina.sh run -Dserver.port=${PORT:-8080}'
