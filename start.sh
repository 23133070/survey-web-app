#!/bin/bash

# Get port from environment variable (default to 8080)
PORT=${PORT:-8080}

echo "Starting Survey App on port $PORT"

# Run the application with embedded Tomcat
java -cp "target/classes:target/survey-app/WEB-INF/lib/*" \
     -Dserver.port=$PORT \
     murach.Main