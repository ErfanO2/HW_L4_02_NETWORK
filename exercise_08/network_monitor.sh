#!/bin/bash
# macOS network monitor: interface counters, bandwidth estimate,
# established connections, and top IPs by observed packet bytes.
# tcpdump may require sudo for packet capture.

set -u

INTERVAL=5
LOG_FILE="monitoring_log.txt"

INTERFACE="$(route -n get default 2>/dev/null | awk '/interface:/{print $2; exit}')"
if [ -z "$INTERFACE" ]; then
  echo "Could not determine the default network interface."
  exit 1
fi

if ! command -v tcpdump >/dev/null 2>&1; then
  echo "tcpdump is required but was not found."
  exit 1
fi

get_counters() {
  netstat -ibn 2>/dev/null | awk -v iface="$INTERFACE" \
    '$1 == iface && $3 ~ /^<Link#/ {print $7, $10; found=1; exit}
     END {if (!found) exit 1}'
}

read -r PREV_IN PREV_OUT < <(get_counters) || {
  echo "Could not read interface counters for $INTERFACE."
  exit 1
}

echo "Monitoring interface: $INTERFACE"
echo "Interval: ${INTERVAL}s"
echo "Log file: $LOG_FILE"
echo "Press Ctrl+C to stop."
echo

while true; do
  START_TIME="$(date '+%Y-%m-%d %H:%M:%S')"
  sleep "$INTERVAL"

  read -r CUR_IN CUR_OUT < <(get_counters) || {
    echo "Could not read interface counters."
    continue
  }

  DOWN=$((CUR_IN - PREV_IN))
  UP=$((CUR_OUT - PREV_OUT))
  [ "$DOWN" -lt 0 ] && DOWN=0
  [ "$UP" -lt 0 ] && UP=0

  DOWN_BPS=$((DOWN / INTERVAL))
  UP_BPS=$((UP / INTERVAL))

  ESTABLISHED="$(netstat -an 2>/dev/null | awk '$6 == "ESTABLISHED" {n++} END {print n+0}')"

  PCAP_FILE="$(mktemp -t network_monitor).pcap"
  sudo -n tcpdump -nn -i "$INTERFACE" -G "$INTERVAL" -W 1 -w "$PCAP_FILE" ip >/dev/null 2>&1 || true

TOP_IPS="$(tcpdump -nn -r "$PCAP_FILE" 2>/dev/null |
  awk '
    function get_ip(endpoint, parts, n) {
      sub(/:$/, "", endpoint)
      n = split(endpoint, parts, "[.]")
      if (n == 5) {
        return parts[1] "." parts[2] "." parts[3] "." parts[4]
      }
      return endpoint
    }

    / IP / {
      src = get_ip($3)
      dst = get_ip($5)
      bytes = ""

      for (i = 1; i <= NF; i++) {
        if ($i == "length" && (i+1) <= NF) {
          bytes = $(i+1)
          break
        }
      }

      if (bytes ~ /^[0-9]+$/) {
        traffic[src] += bytes
        traffic[dst] += bytes
      }
    }

    END {
      for (ip in traffic) print traffic[ip], ip
    }
  ' | sort -nr | head -n 5)"

  rm -f "$PCAP_FILE"

  if [ -z "$TOP_IPS" ]; then
    TOP_IPS="No packet data captured (sudo permission or low traffic may be the cause)."
  fi

  {
    echo "===== $START_TIME ====="
    echo "Interface: $INTERFACE"
    echo "Download: $DOWN bytes in ${INTERVAL}s (~${DOWN_BPS} B/s)"
    echo "Upload:   $UP bytes in ${INTERVAL}s (~${UP_BPS} B/s)"
    echo "Established connections: $ESTABLISHED"
    echo "Top IPs by observed packet bytes (sampled capture):"
    echo "$TOP_IPS"
    echo
  } | tee -a "$LOG_FILE"

  PREV_IN="$CUR_IN"
  PREV_OUT="$CUR_OUT"
done
