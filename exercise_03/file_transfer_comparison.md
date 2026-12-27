# FTP vs SFTP vs SCP

## 1. Main differences

| Protocol | Meaning | Security | Typical use |
|---|---|---|---|
| FTP | File Transfer Protocol | Traditional FTP sends credentials and data without encryption unless extended with TLS (FTPS) | Legacy or isolated environments |
| SFTP | SSH File Transfer Protocol | Runs over SSH; encrypts authentication and file transfer | Secure file management and transfers |
| SCP | Secure Copy Protocol | Uses SSH encryption and authentication | Simple direct file copy |

**Important:** SFTP is not "FTP over SSH". It is a separate file-transfer protocol that operates through SSH.

## 2. Advantages and disadvantages

### FTP
**Advantages**
- Widely supported by older systems and tools.
- Can be useful in legacy environments.

**Disadvantages**
- Plain FTP does not encrypt credentials or transferred data.
- Often needs additional firewall/NAT configuration because of its data connections.
- Should not be used for sensitive transfers unless protected by a secure variant such as FTPS.

### SFTP
**Advantages**
- Encrypts data and authentication through SSH.
- Supports listing, uploading, downloading, renaming, and remote file operations.
- Usually works through a single SSH service/port.

**Disadvantages**
- Requires an SSH server and account access.
- May be less convenient for systems that only support FTP.

### SCP
**Advantages**
- Simple command for copying files between hosts.
- Uses SSH encryption and authentication.
- Useful for quick one-off transfers.

**Disadvantages**
- Less suitable than SFTP for interactive file management.
- Offers fewer file-management features.
- Modern OpenSSH SCP uses SFTP internally by default; legacy SCP mode differs.

## 3. Which is suitable for each scenario?

- **Legacy system that only supports plain FTP:** FTP may be required for compatibility, but avoid sending sensitive data over untrusted networks. Prefer FTPS or migration to SFTP.
- **Secure upload/download and remote directory management:** SFTP is generally the best choice.
- **Quickly copy one file to a known remote path:** SCP is convenient.

## 4. Command examples

### FTP
Connect to an FTP server (use only where the server/network is trusted or FTP is otherwise protected):

```bash
ftp ftp.example.com
```

### SFTP
Connect interactively:

```bash
sftp username@example.com
```

Upload a local file from the SFTP prompt:

```text
put report.txt
```

### SCP
Copy a local file to a remote server:

```bash
scp report.txt username@example.com:/home/username/
```

Replace the example hostname, username, and paths with values supplied by the administrator. Do not put real passwords in command history.
