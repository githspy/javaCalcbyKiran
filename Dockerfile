
# Base image: Tomcat 9 with Java 17
FROM tomcat:9.0-jdk17

# Copy Maven-generated WAR into Tomcat
COPY target/webapp.war /usr/local/tomcat/webapps/ROOT.war

# Expose Tomcat port
EXPOSE 8080

# Start Tomcat
CMD ["catalina.sh", "run"]
