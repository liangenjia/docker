FROM alpine:3.21

COPY tls config.ldif base.ldif user.ldif group.ldif docker-entrypoint.sh /tmp/

RUN apk add --no-cache --no-check-certificate\
    openldap \
    openldap-clients \
    openldap-back-mdb && \
    mkdir -p /var/lib/openldap/run/ && \
    mkdir -p /etc/openldap/slapd.d/ && \
    slapadd -F /etc/openldap/slapd.d/ -n 0 -l /tmp/config.ldif && \
    slapadd -F /etc/openldap/slapd.d/ -n 1 -l /tmp/base.ldif && \
    slapadd -F /etc/openldap/slapd.d/ -n 1 -l /tmp/user.ldif && \
    slapadd -F /etc/openldap/slapd.d/ -n 1 -l /tmp/group.ldif

EXPOSE 389

ENTRYPOINT ["/tmp/docker-entrypoint.sh"]
