#!/bin/sh
mkdir -p /var/log/app

LOGFILE="/var/log/app/app.log"
N=0

echo "[$(date '+%Y-%m-%d %H:%M:%S')] INFO  [generator] Iniciando generador de logs -> $LOGFILE"

while true; do
    TS=$(date '+%Y-%m-%d %H:%M:%S')

    awk -v ts="$TS" -v n="$N" 'BEGIN {
        for (i = 0; i < 2000; i++) {
            printf "[%s] INFO  [app-generator] evento=%d servicio=app-principal nivel=INFO mensaje=Simulacion-de-evento-del-sistema-de-monitoreo-distribuido\n", ts, n+i
        }
    }' >> "$LOGFILE"

    N=$((N + 2000))
    sleep 1
done
