FROM nginx:alpine

# ARG untuk personalisasi identitas kantin (diisi lewat build.args di docker-compose.yml)
ARG KANTIN_NAME="Kantin Kampus"
ARG LOKASI_NAME="Gedung Utama"
ARG KAMPUS_NAME="Kampus"

# Hapus konfigurasi default nginx bawaan image
RUN rm -f /etc/nginx/conf.d/default.conf

# Salin custom nginx config
COPY nginx/default.conf /etc/nginx/conf.d/default.conf

# Salin semua file HTML/CSS/JSON ke document root nginx
COPY html/ /usr/share/nginx/html/

# Salin entrypoint.sh
COPY entrypoint.sh /entrypoint.sh

# Ganti semua placeholder di file HTML dengan nilai ARG, lalu beri izin eksekusi entrypoint.sh
RUN sed -i "s|KANTIN_PLACEHOLDER|${KANTIN_NAME}|g" /usr/share/nginx/html/*.html && \
    sed -i "s|LOKASI_PLACEHOLDER|${LOKASI_NAME}|g" /usr/share/nginx/html/*.html && \
    sed -i "s|KAMPUS_PLACEHOLDER|${KAMPUS_NAME}|g" /usr/share/nginx/html/*.html && \
    chmod +x /entrypoint.sh

EXPOSE 80

ENTRYPOINT ["/entrypoint.sh"]
