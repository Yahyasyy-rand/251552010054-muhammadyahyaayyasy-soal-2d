#!/bin/sh
set -e

# Baca kredensial dari Docker Secrets (di-mount otomatis oleh Docker di /run/secrets/)
AUTH_USER=$(cat /run/secrets/username)
AUTH_PASS=$(cat /run/secrets/password)

# Generate auth-config.js yang akan dibaca oleh login.html di browser
cat > /usr/share/nginx/html/auth-config.js <<EOF
const AUTH_USER = "${AUTH_USER}";
const AUTH_PASS = "${AUTH_PASS}";
EOF

echo "[entrypoint] auth-config.js berhasil dibuat dari Docker Secrets."

# Jalankan Nginx di foreground (wajib exec agar signal container diteruskan dengan benar)
exec nginx -g 'daemon off;'
