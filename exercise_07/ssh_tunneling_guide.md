# SSH Tunneling Guide

SSH tunneling sends network traffic through an encrypted SSH connection. It can be used to connect to services that are not directly accessible.

The examples use fake server names and usernames. Replace them with real values when using your own server.

## 1. Local port forwarding

Local forwarding lets us access a remote service through a port on our own computer.

**Example**

Imagine a database is available on a remote network at `db.internal:5432`. We can connect to it through an SSH server:

```bash
ssh -L 15432:db.internal:5432 username@bastion.example.com
```

Now we can connect our database client to:

```text
127.0.0.1:15432
```

**Real use case:** Accessing a company database from a laptop without making the database public.

## 2. Remote port forwarding

Remote forwarding does the opposite. It makes a service running on our computer reachable through a port on a remote SSH server.

**Example**

Imagine a web server is running on our computer at `localhost:3000`. We can use:

```bash
ssh -R 18080:localhost:3000 username@remote.example.com
```

If the SSH server allows remote forwarding, a connection to `localhost:18080` on that server will reach our local web server.

**Real use case:** Letting someone on a remote server test a web application running on our computer.

## 3. Dynamic port forwarding (SOCKS proxy)

Dynamic forwarding creates a local SOCKS proxy. Applications that use this proxy can send their traffic through the SSH server.

**Example**

```bash
ssh -D 1080 -N username@bastion.example.com
```

Then configure the application to use a SOCKS5 proxy:

```text
Host: 127.0.0.1
Port: 1080
```

**Real use case:** Sending selected application traffic through an organization's SSH server.

## 4. Security considerations

- Only connect to servers you are allowed to use.
- Keep your private SSH key safe.
- Forward only the ports you need.
- SSH encrypts traffic between your computer and the SSH server. It does not automatically encrypt traffic after that point.
- The SSH server must allow port forwarding for these commands to work.