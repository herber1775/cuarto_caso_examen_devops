#!/bin/sh
LOGFILE="/var/log/app/app.log"
MAX_SIZE=5242880  # 5 MB

echo "[$(date '+%Y-%m-%d %H:%M:%S')] INFO  [rotator] Verificando tamanio de $LOGFILE..."

if [ ! -f "$LOGFILE" ]; then
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] WARN  [rotator] Archivo $LOGFILE no encontrado. Nada que rotar."
    exit 0
fi

SIZE=$(stat -c %s "$LOGFILE" 2>/dev/null || wc -c < "$LOGFILE")

echo "[$(date '+%Y-%m-%d %H:%M:%S')] INFO  [rotator] Tamanio actual: ${SIZE} bytes / ${MAX_SIZE} bytes maximo."

if [ "$SIZE" -ge "$MAX_SIZE" ]; then
    TIMESTAMP=$(date '+%Y%m%d_%H%M%S')
    ROTATED="/var/log/app/app_${TIMESTAMP}.log"

    mv "$LOGFILE" "$ROTATED"
    touch "$LOGFILE"
    chmod 644 "$LOGFILE"

    echo "[$(date '+%Y-%m-%d %H:%M:%S')] INFO  [rotator] Rotacion completada: app.log -> app_${TIMESTAMP}.log (${SIZE} bytes)"
else
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] INFO  [rotator] Sin rotacion necesaria. Limite no alcanzado."
fi
