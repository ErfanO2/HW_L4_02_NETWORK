# FTP vs SFTP vs SCP

## 1. Main differences

These three protocols are used to transfer files between computers, but they work differently.

| Protocol | Security | Main use |
|---|---|---|
| FTP | Does not encrypt data by default | Basic file transfer |
| SFTP | Encrypts data using SSH | Secure file transfer |
| SCP | Encrypts data using SSH | Copying files between computers |

SFTP and SCP both use SSH, but they are not the same protocol. SFTP is designed for managing and transferring files, while SCP is mainly used to copy files.

## 2. Advantages and disadvantages

### FTP

**Advantages**
- Easy to use.
- Supported by many older systems.

**Disadvantages**
- Does not encrypt usernames, passwords, or files by default.
- Not a good choice for transferring sensitive data over the internet.

### SFTP

**Advantages**
- Encrypts files and login information.
- Can upload, download, rename, and manage files.
- Uses SSH for secure connections.

**Disadvantages**
- Needs an SSH server.
- May not work with systems that only support FTP.

### SCP

**Advantages**
- Simple way to copy files between computers.
- Uses SSH to protect the transfer.
- Useful when you only need to copy files.

**Disadvantages**
- Has fewer file management features than SFTP.
- Not as useful for working with remote directories.

## 3. When should we use each one?

- **FTP:** When working with an old system that only supports FTP. It should not be used for sensitive data without additional protection.
- **SFTP:** When you need to transfer files securely and manage files on a remote server.
- **SCP:** When you just want to copy a file from one computer to another.

## 4. Command examples

### FTP

```bash
ftp ftp.example.com
```

### SFTP

Connect to a server:

```bash
sftp username@example.com
```

Upload a file after connecting:

```text
put report.txt
```

### SCP

Copy a file to a remote server:

```bash
scp report.txt username@example.com:/home/username/
```

Replace the example username, server name, and file paths with your own values.