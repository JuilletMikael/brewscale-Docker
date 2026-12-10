FROM maven:3.9-eclipse-temurin
RUN useradd --system --shell /usr/sbin/nologin brewscale
WORKDIR /brewscale
COPY ./ ./
RUN mvn package
USER brewscale
CMD ["java", "-jar", "target/brewscale.jar"]