#!/usr/bin/env sh

slapd -h "ldap:/// ldaps:///" -F /etc/openldap/slapd.d -d 20 && while true; do sleep 1; done
