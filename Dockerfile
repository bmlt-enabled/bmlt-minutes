FROM wordpress:7.2-php8.4-apache

RUN apt-get update && \
	apt-get install -y --no-install-recommends ssl-cert && \
	rm -r /var/lib/apt/lists/* && \
	a2enmod ssl rewrite expires && \
	a2ensite default-ssl

EXPOSE 80
EXPOSE 443
