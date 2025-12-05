# Create Self-Signed Certificates and Keys with OpenSSL
## Creating the Certificate Authority's Certificate and Keys
1. Generate a private key for the CA:
```
$ openssl genrsa 2048 > ca-key.pem
```
2. Generate the X509 certificate for the CA:
```
$ openssl req -new -x509 -nodes \
   -key ca-key.pem \
   -out ca-cert.pem
```
## Creating the Server's Certificate and Keys
1. Generate the private key and the X509 certificate for the server:
```
$ openssl req -newkey rsa:2048 -noenc \
   -keyout server-key.pem \
   -x509 -CA ca-cert.pem -CAkey ca-key.pem \
   -subj "/C=AU/ST=Some-State/O=Internet Widgits Pty Ltd/CN=TWTRKEI324LT"\
   -addext "subjectAltName = DNS:TWTRKEI324LT,DNS:TWTRKEI324LT.corp.jabil.org,IP:10.141.34.124,IP:127.0.1.1" \
   -out server-cert.pem
```
## Creating the Client's Certificate and Keys
1. Generate the private key and the X509 certificate for the client:
```
$ openssl req -newkey rsa:2048 -noenc \
   -keyout client-key.pem \
   -x509 -CA ca-cert.pem -CAkey ca-key.pem \
   -subj "/C=AU/ST=Some-State/O=Internet Widgits Pty Ltd/CN=AMIAC620D0A283C"\
   -addext "subjectAltName = DNS:AMIAC620D0A283C,IP:10.141.34.123,IP:10.141.33.159" \
   -out client-cert.pem
```
## Verifying the Certificates
1. Verify the server certificate:
```
$ openssl verify -CAfile ca-cert.pem \
   ca-cert.pem \
   server-cert.pem
```
2. Verify the client certificate:
```
$ openssl verify -CAfile ca-cert.pem \
   ca-cert.pem \
   client-cert.pem
```
