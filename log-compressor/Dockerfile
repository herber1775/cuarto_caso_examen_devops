FROM alpine:3.19

COPY scripts/compress.sh /usr/local/bin/compress.sh
RUN sed -i 's/\r$//' /usr/local/bin/compress.sh \
    && chmod +x /usr/local/bin/compress.sh

# Cron: compresion cada 2 minutos
RUN echo "*/2 * * * * /usr/local/bin/compress.sh >> /var/log/app/compressor.log 2>&1" >> /etc/crontabs/root

CMD ["crond", "-f", "-d", "8"]
