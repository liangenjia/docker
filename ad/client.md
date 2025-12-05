# Usage
```
LDAPTLS_REQCERT=demand LDAPTLS_CERT=/path/to/client-cert.pem LDAPTLS_KEY=/path/to/client-key.pem ldapsearch -H 'ldaps://${ip}' -b 'dc=example,dc=com' -x '*'
```
