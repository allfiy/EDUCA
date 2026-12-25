FROM ubuntu:latest

RUN apt-get update && \
    apt-get install -y apache2 php libapache2-mod-php php-mysql && \
    a2enmod rewrite && \
    apt-get clean

COPY educa.conf /etc/apache2/sites-available/000-default.conf

EXPOSE 80

CMD ["apachectl", "-D", "FOREGROUND"]
