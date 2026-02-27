FROM php:8.3-apache

# Install ekstensi PHP yang dibutuhkan OJS
RUN apt-get update && apt-get install -y \
    libpng-dev \
    libjpeg-dev \
    libfreetype6-dev \
    libicu-dev \
    libzip-dev \
    zip \
    unzip \
    git \
    curl && \
    docker-php-ext-configure gd --with-freetype --with-jpeg && \
    # Tambahkan bcmath, ftp, dan zip di baris ini
    docker-php-ext-install gd intl mysqli pdo pdo_mysql bcmath ftp zip && \
    a2enmod rewrite


# Set permission agar bisa diakses oleh Apache
RUN chown -R www-data:www-data /var/www/html && chmod -R 775 /var/www/html

# Membuat direktori files
RUN mkdir -p /var/www/html/files \
    && chown -R www-data:www-data /var/www/html/files \
    && chmod -R 755 /var/www/html/files

# Expose port 80 untuk akses web
EXPOSE 80

CMD ["apache2-foreground"]
