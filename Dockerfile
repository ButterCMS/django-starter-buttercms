FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    DJANGO_SETTINGS_MODULE=config.settings.production \
    PORT=80

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

RUN DJANGO_SECRET_KEY=collectstatic-only DJANGO_ADMIN_URL=admin/ python manage.py collectstatic --noinput

CMD gunicorn config.wsgi --bind 0.0.0.0:$PORT --workers 2
