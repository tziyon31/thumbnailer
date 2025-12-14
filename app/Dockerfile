FROM eclipse-temurin:8-jre-jammy
WORKDIR /opt/thumbnailer
COPY target/*.jar app.jar
COPY /target/lib/ lib/
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh
ENV TN_SIZE=150
VOLUME ["/pics"]
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]

