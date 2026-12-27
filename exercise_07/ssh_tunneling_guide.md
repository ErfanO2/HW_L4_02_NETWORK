# SSH Tunneling Guide

SSH tunneling forwards network traffic through an encrypted SSH connection.

The examples use documentation-only values. Replace usernames, hostnames, and ports with values from a server administrator.

## 1. Local port forwarding

Local forwarding makes a service reachable through a port on the local computer. Traffic sent to the local port travels through SSH and is forwarded from the SSH server to the target service.

**Example**

A database is reachable from an SSH server at `db.internal:5432`. From the laptop:

```bash
ssh -L 15432:db.internal:5432 username@bastion.example.com
```

Then configure the local database client to connect to:

```text
127.0.0.1:15432
```

**Real use case:** A developer securely accesses an internal database that is not exposed directly to the public internet.

## 2. Remote port forwarding

Remote forwarding opens a listening port on the remote SSH server and forwards incoming connections through the SSH connection to a service reachable from the local machine.

**Example**

A local development web server listens on `localhost:3000`. Run:

```bash
ssh -R 18080:localhost:3000 username@remote.example.com
```

If the SSH server permits remote forwarding, a service on the remote host can connect to its `localhost:18080` and reach the developer's local web server.

**Real use case:** Temporarily make a locally running development application reachable from a remote machine for testing. Server-side SSH policy controls whether and where the forwarded port can be accessed.

## 3. Dynamic port forwarding (SOCKS proxy)

Dynamic forwarding creates a local SOCKS proxy. Applications configured to use that proxy can send different destination connections through the SSH server.

**Example**

```bash
ssh -D 1080 -N username@bastion.example.com
```

Configure a browser or other application to use a SOCKS5 proxy at:

```text
Host: 127.0.0.1
Port: 1080
```

**Real use case:** Route selected application traffic through an organization's SSH gateway when authorized by the organization.

## 4. Security considerations

- Use SSH only on servers and networks where you are authorized.
- Keep private keys protected and verify server host keys.
- Forward only the ports needed.
- Remember that SSH encrypts the tunnel between the client and SSH server; it does not automatically encrypt traffic beyond the tunnel endpoint.
- Remote forwarding may be restricted by server configuration.
