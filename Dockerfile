# Test/dev runtime for the Brevity PHP SDK.
#
# PHP 8.4 matches the locked dev toolchain in composer.lock
# (guzzle 8, illuminate/support v13, phpunit 13).
# The library supports PHP 8.2+ — this image only runs the suite.
FROM php:8.4-cli

# git + unzip let Composer fetch and extract dist packages without ext-zip.
RUN apt-get update \
    && apt-get install -y --no-install-recommends git unzip \
    && rm -rf /var/lib/apt/lists/*

# Composer from its official image.
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

ENV COMPOSER_CACHE_DIR=/tmp/composer-cache

# PHPStan lives in the image (and in CI via setup-php tools), not in the
# package's require-dev, so it never takes part in dependency resolution.
RUN composer global require --no-interaction phpstan/phpstan \
    && ln -s /root/.composer/vendor/bin/phpstan /usr/local/bin/phpstan

WORKDIR /app

# Install dependencies (from the committed lock) and run the tests.
CMD ["sh", "-c", "composer install --no-interaction --prefer-dist && vendor/bin/phpunit"]
