#!/bin/sh
LOG_DIR="/var/log/app"

echo "[$(date '+%Y-%m-%d %H:%M:%S')] INFO  [compressor] Buscando logs rotados para comprimir en $LOG_DIR..."

COUNT=0

for logfile in "$LOG_DIR"/app_*.log; do
    [ -f "$logfile" ] || continue

    gzip "$logfile"
    chmod 644 "${logfile}.gz"

    echo "[$(date '+%Y-%m-%d %H:%M:%S')] INFO  [compressor] Comprimido: $(basename "$logfile") -> $(basename "$logfile").gz"
    COUNT=$((COUNT + 1))
done

if [ "$COUNT" -eq 0 ]; then
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] INFO  [compressor] No hay logs rotados para comprimir."
else
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] INFO  [compressor] Total comprimidos: $COUNT archivo(s)."
fi
