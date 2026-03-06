#!/bin/sh
LOG_DIR="/var/log/app"
MAX_MINUTES=10

echo "[$(date '+%Y-%m-%d %H:%M:%S')] INFO  [cleaner] Buscando archivos .gz mayores a ${MAX_MINUTES} minutos en $LOG_DIR..."

find "$LOG_DIR" -maxdepth 1 -name "app_*.log.gz" -mmin "+${MAX_MINUTES}" > /tmp/to_delete.txt

COUNT=0
while IFS= read -r file; do
    [ -f "$file" ] || continue
    rm -f "$file"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] INFO  [cleaner] Eliminado: $(basename "$file")"
    COUNT=$((COUNT + 1))
done < /tmp/to_delete.txt

rm -f /tmp/to_delete.txt

if [ "$COUNT" -eq 0 ]; then
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] INFO  [cleaner] No hay archivos para eliminar."
else
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] INFO  [cleaner] Total eliminados: $COUNT archivo(s)."
fi

REMAINING=$(find "$LOG_DIR" -maxdepth 1 -name "app_*.log.gz" 2>/dev/null | wc -l | tr -d ' ')
echo "[$(date '+%Y-%m-%d %H:%M:%S')] INFO  [cleaner] Archivos .gz restantes en disco: $REMAINING"
