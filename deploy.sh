dockerlab #!/bin/bash
# ================================================
# Al-Hakim at-Termiziy loyihasi — Deploy skripti
# Ishlatish: bash deploy.sh
# ================================================

set -e  # Xato bo'lsa to'xta

echo "========================================"
echo "  Termiziy loyihasi deploy boshlandi"
echo "========================================"

# ── 1. Docker o'rnatish ──────────────────────
echo ""
echo "[1/6] Docker o'rnatilmoqda..."
if ! command -v docker &> /dev/null; then
    curl -fsSL https://get.docker.com | sh
    sudo usermod -aG docker $USER
    echo "Docker o'rnatildi."
else
    echo "Docker allaqachon o'rnatilgan."
fi

# ── 2. Docker Compose o'rnatish ──────────────
echo ""
echo "[2/6] Docker Compose tekshirilmoqda..."
if ! command -v docker-compose &> /dev/null; then
    sudo apt-get update -y
    sudo apt-get install -y docker-compose
    echo "Docker Compose o'rnatildi."
else
    echo "Docker Compose allaqachon o'rnatilgan."
fi

# ── 3. Loyihani clone qilish ─────────────────
echo ""
echo "[3/6] Loyiha yuklanmoqda..."
PROJECT_DIR="/home/$USER/termiziy"

if [ -d "$PROJECT_DIR" ]; then
    echo "Loyiha allaqachon mavjud. Yangilanmoqda..."
    cd "$PROJECT_DIR"
    git pull origin main
else
    git clone https://github.com/nalouddin/termiziy.git "$PROJECT_DIR"
    cd "$PROJECT_DIR"
fi

# ── 4. .env fayl yaratish ────────────────────
echo ""
echo "[4/6] .env fayli tekshirilmoqda..."
if [ ! -f "$PROJECT_DIR/.env" ]; then
    # Tasodifiy SECRET_KEY yaratish
    SECRET=$(python3 -c "import secrets; print(secrets.token_urlsafe(50))")
    SERVER_IP=$(hostname -I | awk '{print $1}')

    cat > "$PROJECT_DIR/.env" <<EOF
SECRET_KEY=$SECRET
DEBUG=False
ALLOWED_HOSTS=$SERVER_IP,localhost,127.0.0.1,hakimiya.uz,www.hakimiya.uz
EOF
    echo ".env fayli yaratildi."
    echo "Server IP: $SERVER_IP"
else
    echo ".env fayli allaqachon mavjud."
fi

# ── 5. entrypoint.sh satir oxirlarini tuzatish ──
echo ""
echo "[5/6] entrypoint.sh tuzatilmoqda..."
sed -i 's/\r//' "$PROJECT_DIR/entrypoint.sh"
chmod +x "$PROJECT_DIR/entrypoint.sh"

# ── 6. Docker build va ishga tushirish ───────
echo ""
echo "[6/6] Docker build va ishga tushirilmoqda..."
cd "$PROJECT_DIR"
docker-compose down 2>/dev/null || true
docker-compose up -d --build

# ── Natija ───────────────────────────────────
echo ""
echo "========================================"
echo "  Deploy muvaffaqiyatli tugadi!"
echo "========================================"
SERVER_IP=$(hostname -I | awk '{print $1}')
echo ""
echo "  Sayt:        http://$SERVER_IP/"
echo "  Admin panel: http://$SERVER_IP/admin/"
echo ""
echo "  Superuser yaratish uchun:"
echo "  docker-compose exec web python manage.py createsuperuser"
echo ""
echo "  Loglarni ko'rish:"
echo "  docker-compose logs -f"
echo "========================================"

