#!/bin/bash
echo "Starting VemgalMart Backend..."
echo ""
echo "Make sure you have:"
echo "1. Java 17+ installed"
echo "2. MySQL running on localhost:3306"
echo "3. Database 'vemgalmart_db' created"
echo ""
echo "Starting Spring Boot application..."
cd vemgal-mart-backend
mvn spring-boot:run
