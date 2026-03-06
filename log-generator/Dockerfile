FROM alpine:3.19

COPY scripts/generate.sh /usr/local/bin/generate.sh
RUN sed -i 's/\r$//' /usr/local/bin/generate.sh \
    && chmod +x /usr/local/bin/generate.sh

CMD ["/usr/local/bin/generate.sh"]
