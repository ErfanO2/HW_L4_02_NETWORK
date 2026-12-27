# SSL and TLS Best Practices

## 1. Difference between SSL and TLS

SSL (Secure Sockets Layer) and TLS (Transport Layer Security) are cryptographic protocols designed to protect data exchanged over a network.

- SSL is the older protocol family. SSL 2.0 and SSL 3.0 are obsolete and insecure.
- TLS is the successor to SSL. TLS 1.2 and TLS 1.3 are the commonly accepted secure versions.
- In everyday conversation, people sometimes say "SSL certificate", but modern HTTPS connections use TLS.

TLS provides confidentiality through encryption, integrity checks to detect tampering, and authentication through digital certificates.

## 2. Self-signed vs CA-signed certificates

### Self-signed certificate
A self-signed certificate is signed by its own creator rather than by a publicly trusted Certificate Authority (CA).

**Advantages**
- Can be created without paying a public CA.
- Useful for local development, labs, and controlled internal systems.
- The owner controls its creation and lifecycle.

**Disadvantages**
- Browsers and operating systems do not normally trust it automatically.
- Users may see certificate warnings unless the certificate is explicitly installed as trusted.
- It does not provide the same independently verified identity assurance as a certificate issued by a trusted CA.

### CA-signed certificate
A CA-signed certificate is digitally signed by a Certificate Authority trusted by the client through its trust store.

**Advantages**
- Usually trusted automatically by browsers and operating systems when the chain is valid.
- Supports domain identity validation according to the CA's validation process.
- Suitable for public websites and services.

**Disadvantages**
- Requires domain control validation and certificate lifecycle management.
- Certificates expire and must be renewed.
- Misconfiguration or compromise of a CA can affect trust.

## 3. Five SSL/TLS best practices

1. **Use modern TLS versions:** Enable TLS 1.2 and preferably TLS 1.3. Disable SSL and obsolete TLS versions.
2. **Validate certificates:** Check the hostname, validity period, certificate chain, and trusted issuer. Never ignore certificate warnings in production.
3. **Protect private keys:** Restrict file permissions, avoid committing private keys to Git, and rotate keys if exposure is suspected.
4. **Use secure configurations:** Prefer modern cipher suites and disable weak algorithms and obsolete protocol options.
5. **Renew and monitor certificates:** Track expiration dates, automate renewal where possible, and test the renewal process.

## 4. Why HTTP is unsafe and how HTTPS provides security

Plain HTTP does not encrypt application data in transit. A person able to observe or modify traffic on the network may read information or tamper with requests and responses.

HTTPS uses HTTP over TLS. TLS establishes an encrypted connection and authenticates the server using its certificate. It also protects message integrity, helping detect unauthorized modification.

HTTPS does not make a website automatically trustworthy or protect against every form of attack. It protects the connection between the client and the HTTPS endpoint.
