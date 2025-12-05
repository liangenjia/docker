FROM alpine

COPY docker-entrypoint.sh /tmp/
COPY named.conf /etc/bind/

RUN apk add --no-cache \
    bind \
    krb5 \
    samba-dc && \
    rm /etc/samba/smb.conf

COPY smb.conf /etc/samba/smb.conf
COPY --chmod=0600 tls /var/lib/samba/private/tls

EXPOSE 389
EXPOSE 636

ENTRYPOINT ["/tmp/docker-entrypoint.sh"]
