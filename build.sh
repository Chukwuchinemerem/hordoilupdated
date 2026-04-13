#!/usr/bin/env bash
set -o errexit

echo "=== Installing dependencies ==="
pip install -r requirements.txt

echo "=== Creating directories ==="
mkdir -p core/static/core/css
mkdir -p core/static/core/js

# Create media dir — on Render disk it's /var/data/media, locally it's ./media
if [ "$RENDER_DISK" = "True" ]; then
    mkdir -p /var/data/media
    mkdir -p /var/data/media/equipment
    mkdir -p /var/data/media/kyc/ids
    mkdir -p /var/data/media/kyc/selfies
    mkdir -p /var/data/media/listings
    echo "=== Render disk media directories created ==="
else
    mkdir -p media
fi

echo "=== Collecting static files ==="
python manage.py collectstatic --no-input --clear

echo "=== Running migrations ==="
python manage.py migrate --no-input

echo "=== Creating superuser and seeding data ==="
python manage.py create_superuser

echo "=== Build complete ==="
