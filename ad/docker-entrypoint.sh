#!/usr/bin/env sh

samba-tool domain provision \
    --use-rfc2307 \
    --realm=EXAMPLE.COM \
    --domain=EXAMPLE \
    --server-role=dc \
    --dns-backend=BIND9_DLZ \
    --adminpass=P@ssw0rd

samba-tool user create AdAdmin P@ssw0rd
samba-tool user create AdOperator P@ssw0rd
samba-tool user create AdUser P@ssw0rd
samba-tool user create AdOem P@ssw0rd
samba-tool user create AdNone P@ssw0rd

samba-tool group create AdAdminGroup
samba-tool group create AdOperatorGroup
samba-tool group create AdUserGroup
samba-tool group create AdOemGroup
samba-tool group create AdNoneGroup

samba-tool group addmembers AdAdminGroup AdAdmin
samba-tool group addmembers AdOperatorGroup AdOperator
samba-tool group addmembers AdUserGroup AdUser
samba-tool group addmembers AdOemGroup AdOem
samba-tool group addmembers AdNoneGroup AdNone

named
samba -d 10 -F --debug-stdout
