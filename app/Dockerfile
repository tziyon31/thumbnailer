FROM eclipse-temurin:8-jre-jammy
WORKDIR /opt/thumbnailer
COPY app/target/*-SNAPSHOT.jar app.jar
COPY app/target/lib/ lib/
COPY entry-point.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh
ENV TN_SIZE=150
VOLUME ["/pics"]
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]

