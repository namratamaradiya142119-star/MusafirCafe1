
# Build the Java web application
FROM maven:3.9.9-eclipse-temurin-11 AS build

WORKDIR /app
COPY pom.xml .
COPY src ./src

RUN mvn -e clean package -DskipTests

# Run the application using Tomcat 9
FROM tomcat:9.0-jdk11-temurin

RUN rm -rf /usr/local/tomcat/webapps/*

COPY --from=build /app/target/MusafirCafe1.war \
    /usr/local/tomcat/webapps/MusafirCafe1.war

# Render uses port 10000 by default
RUN sed -i 's/port="8080"/port="10000"/' \
    /usr/local/tomcat/conf/server.xml

EXPOSE 10000

CMD ["catalina.sh", "run"]
