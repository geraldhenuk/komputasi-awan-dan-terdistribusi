# Simulasi "VM Linux kustom" - pakai base image OS penuh, BUKAN slim/alpine,
# supaya mendekati pengalaman provisioning VM (banyak tool tersedia).
FROM ubuntu:22.04

# Install tool yang dibutuhkan script otomasi (cron untuk penjadwalan, rsync untuk backup)
RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y cron rsync && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /opt/provision

COPY provision.sh .
RUN sed -i 's/\r$//' provision.sh && chmod +x provision.sh

# Jalankan provision.sh otomatis saat container start (simulasi user-data script)
ENTRYPOINT ["./provision.sh"]