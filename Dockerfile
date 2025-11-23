# DEVELOPMENT ONLY
FROM php:8.1-apache

# Install system dependencies for PostgreSQL
RUN apt-get update && apt-get install -y \
    libpq-dev \
    && rm -rf /var/lib/apt/lists/*

# Install PHP extensions
RUN docker-php-ext-install mysqli pdo_mysql pgsql pdo_pgsql

# Enable Apache rewrite module
RUN a2enmod rewrite
