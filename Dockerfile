FROM eclipse-temurin:21-jre-alpine

ADD https://downloads.sourceforge.net/project/davmail/davmail/6.5.1/davmail-6.5.1-3873.zip /tmp/davmail.zip

RUN adduser davmail -D && \
    mkdir /usr/local/davmail && \
    unzip -q /tmp/davmail.zip -d /usr/local/davmail && \
    rm /tmp/davmail.zip

EXPOSE 1080 1143 1389 1110 1025
WORKDIR /usr/local/davmail

USER davmail

CMD ["/usr/local/davmail/davmail", "/etc/davmail/davmail.properties"]
