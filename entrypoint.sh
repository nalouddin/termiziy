#!/bin/sh

echo "==> Migratsiiyalar qo'llanilmoqda..."
python manage.py migrate --noinput

echo "==> Static fayllar to'planmoqda..."
python manage.py collectstatic --noinput

echo "==> Gunicorn ishga tushirilmoqda..."
exec gunicorn core.wsgi:application \
    --bind 0.0.0.0:8000 \
    --workers 3 \
    --timeout 120 \
    --access-logfile - \
    --error-logfile -

