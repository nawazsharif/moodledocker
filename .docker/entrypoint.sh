#!/bin/bash
set -e


# Always ensure correct permissions for html and moodledata
chown -R www-data:www-data /var/www/html || true
chown -R www-data:www-data /var/www/moodledata || true
chmod -R 755 /var/www/html || true
chmod -R 770 /var/www/moodledata || true

# If the Moodle directory is empty, download Moodle 5.0
if [ ! -f /var/www/html/config.php ]; then
    echo "Downloading Moodle 5.0..."
    curl -o moodle.zip -L https://download.moodle.org/download.php/direct/stable500/moodle-latest-500.zip
    unzip moodle.zip -d /tmp
    cp -R /tmp/moodle/* /var/www/html/
    rm -rf /tmp/moodle moodle.zip
    chown -R www-data:www-data /var/www/html || true
    chmod -R 755 /var/www/html || true
fi

exec apache2-foreground
