FROM ubuntu:latest

RUN apt-get update && \
    apt-get install -y apache2 php libapache2-mod-php php-mysqli && \
    apt-get clean

EXPOSE 80

CMD ["apachectl", "-D", "FOREGROUND"]