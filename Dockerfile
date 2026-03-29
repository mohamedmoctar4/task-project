FROM php:8.0.30-cli

WORKDIR /var/www

COPY . .

RUN apt-get update && apt-get install -y zip unzip curl \
    && curl -sS https://getcomposer.org/installer | php \
    && mv composer.phar /usr/local/bin/composer \
    && composer install

CMD ["php", "artisan", "serve", "--host=0.0.0.0", "--port=8000"]