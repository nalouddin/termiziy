# Python 3.13 slim image
FROM python:3.13-slim

# Muhit o'zgaruvchilari
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Ish papkasi
WORKDIR /app

# Tizim paketlari (Pillow uchun)
RUN apt-get update && apt-get install -y \
    gcc \
    libjpeg-dev \
    zlib1g-dev \
    && rm -rf /var/lib/apt/lists/*

# Python kutubxonalarini o'rnatish
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Loyiha fayllarini ko'chirish
COPY . .

# entrypoint.sh ni bajariladigan qilish
RUN chmod +x /app/entrypoint.sh

# Port ochish
EXPOSE 8000

# Ishga tushirish
ENTRYPOINT ["/app/entrypoint.sh"]

