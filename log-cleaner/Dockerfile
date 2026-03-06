FROM alpine:3.19

COPY scripts/clean.sh /usr/local/bin/clean.sh
RUN sed -i 's/\r$//' /usr/local/bin/clean.sh \
    && chmod +x /usr/local/bin/clean.sh

# Cron: limpieza cada 5 minutos
RUN echo "*/5 * * * * /usr/local/bin/clean.sh >> /var/log/app/cleaner.log 2>&1" >> /etc/crontabs/root

CMD ["crond", "-f", "-d", "8"]
