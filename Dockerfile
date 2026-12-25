FROM maven:3.9-eclipse-temurin-17 AS build

WORKDIR /build
COPY pom.xml .
COPY src ./src
RUN mvn -B package

FROM tomcat:9.0-jdk17-temurin

RUN rm -rf /usr/local/tomcat/webapps/* \
    && groupadd --system --gid 10001 tomcat \
    && useradd --system --uid 10001 --gid tomcat --home-dir /usr/local/tomcat \
        --no-create-home --shell /usr/sbin/nologin tomcat \
    && chown -R tomcat:tomcat /usr/local/tomcat/webapps /usr/local/tomcat/logs \
        /usr/local/tomcat/temp /usr/local/tomcat/work
COPY --from=build /build/target/webapp-0.1.war /usr/local/tomcat/webapps/ROOT.war

USER 10001:10001
EXPOSE 8080
