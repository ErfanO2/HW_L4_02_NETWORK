# HW_L4_02_NETWORK

This folder contains solutions for the eight exercises in the supplied assignment.

## Platform notes
- Exercises 1, 4, 6, 7, and 8 are prepared for macOS Terminal.
- Exercises 2, 3, and 5 are Markdown explanations.
- The HTTP server binds to `127.0.0.1` so it is only reachable from the same Mac.
- Exercise 8 uses macOS interface byte counters and a short `tcpdump` sample. Packet capture may require administrator privileges. The top-IP list is a sampled estimate, not a complete accounting of all network traffic.

## Run scripts

From each exercise directory:

```bash
chmod +x test_https.sh
./test_https.sh
```

```bash
python3 http_server.py
```

```bash
chmod +x network_monitor.sh
sudo ./network_monitor.sh
```

For the SSH guide, replace all example hostnames and usernames with values supplied by your administrator. Do not expose private keys.

## Important
The scripts are prepared deliverables, but their runtime output files are generated only when you execute them on your own Mac. Do not submit a fabricated runtime report as if it were produced by your machine.
