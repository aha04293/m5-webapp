FROM registry.access.redhat.com/ubi9/ubi-minimal:latest

RUN microdnf install -y python3 && microdnf clean all

WORKDIR /opt/webapp

# サイトのコンテンツをダウンロードする
ADD https://raw.githubusercontent.com/aha04293/m5-assets/refs/heads/main/index.html /opt/webapp/www/index.html

COPY start.sh /opt/webapp/start.sh

RUN chgrp -R 0 /opt/webapp && chmod -R g=u /opt/webapp
USER 1001

EXPOSE 8080
CMD ["/bin/sh", "/opt/webapp/start.sh"]

LABEL version="2.0"
