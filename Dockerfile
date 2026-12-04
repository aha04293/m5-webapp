FROM registry.access.redhat.com/ubi9/ubi-minimal:latest

RUN microdnf install -y python3 && microdnf clean all

WORKDIR /opt/webapp

RUN mkdir -p /opt/webapp/www && chmod 775 /opt/webapp/www/

# サイトのコンテンツをダウンロードする
ADD https://github.com/aha04293/m5-assets/blob/main/index.html /opt/webapp/www/index.html

COPY start.sh /opt/webapp/start.sh

EXPOSE 8080
CMD ["/bin/sh", "/opt/webapp/start.sh"]
