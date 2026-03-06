FROM alpine:3.19

COPY scripts/rotate.sh /usr/local/bin/rotate.sh
RUN sed -i 's/\r$//' /usr/local/bin/rotate.sh \
    && chmod +x /usr/local/bin/rotate.sh

# Cron: rotacion cada 1 minuto
RUN echo "* * * * * /usr/local/bin/rotate.sh >> /var/log/app/rotator.log 2>&1" >> /etc/crontabs/root

CMD ["crond", "-f", "-d", "8"]
