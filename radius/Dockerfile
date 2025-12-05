FROM alpine

RUN apk add --no-cache \
    freeradius

RUN rm /etc/raddb/mods-config/files/authorize \
       /etc/raddb/clients.conf \
       /usr/share/freeradius/dictionary

COPY --chown=root:radius authorize /etc/raddb/mods-config/files/
COPY --chown=root:radius clients.conf /etc/raddb/
COPY dictionary dictionary.adtest /usr/share/freeradius/

EXPOSE 1812/udp 1813/udp

ENTRYPOINT ["radiusd", "-fX"]
