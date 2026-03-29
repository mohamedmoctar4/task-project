FROM php:8.2-cli

WORKDIR /var/www

# installer dépendances + MySQL driver
RUN apt-get update && apt-get install -y zip unzip curl git \
    && docker-php-ext-install pdo pdo_mysql

# installer composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# copier projet
COPY . .

# installer dépendances Laravel
RUN composer install --no-interaction --prefer-dist

CMD php artisan serve --host=0.0.0.0 --port=8000

