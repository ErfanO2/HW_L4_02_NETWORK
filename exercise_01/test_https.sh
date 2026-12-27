#!/bin/bash
# Test HTTPS certificate validation, TLS version, and certificate expiry.
set -u

HOST="${1:-google.com}"
PORT=443
REPORT="https_test_report.txt"
TMP_CERT="$(mktemp)"
TMP_TLS="$(mktemp)"
trap 'rm -f "$TMP_CERT" "$TMP_TLS"' EXIT

{
  echo "HTTPS TEST REPORT"
  echo "================="
  echo "Target: https://${HOST}"
  echo "Date: $(date)"
  echo

  echo "[1] HTTPS request and certificate validation"
  if curl --fail --silent --show-error --location \
      --output /dev/null \
      --write-out 'HTTP status: %{http_code}\nRemote IP: %{remote_ip}\n' \
      "https://${HOST}"; then
    echo "curl certificate verification: PASSED"
  else
    echo "curl certificate verification/request: FAILED"
  fi
  echo

  echo "[2] TLS version"
  TLS_VERSION="$(openssl s_client -connect "${HOST}:${PORT}" \
      -servername "${HOST}" -brief </dev/null 2>&1 |
      awk '/Protocol version:/ {print $3; exit}')"
  if [ -n "$TLS_VERSION" ]; then
    echo "Negotiated TLS: ${TLS_VERSION}"
  else
    echo "Could not determine TLS version."
  fi
  echo

  echo "[3] Certificate chain verification (OpenSSL)"
  if openssl s_client -connect "${HOST}:${PORT}" -servername "${HOST}" \
      -verify_return_error -showcerts </dev/null >"$TMP_TLS" 2>&1; then
    if grep -q 'Verify return code: 0 (ok)' "$TMP_TLS"; then
      echo "OpenSSL chain verification: PASSED"
    else
      echo "OpenSSL connection completed, but verification result needs review:"
      grep -E 'Verify return code|Verification error' "$TMP_TLS" || true
    fi
  else
    echo "OpenSSL chain verification/connection: FAILED"
    grep -E 'Verify return code|Verification error|error:' "$TMP_TLS" | tail -n 8 || true
  fi
  echo
  echo "Certificate chain (certificate subjects):"
  awk '/-----BEGIN CERTIFICATE-----/{inside=1} inside {print} /-----END CERTIFICATE-----/{inside=0}' "$TMP_TLS" > "$TMP_CERT" 2>/dev/null || true
  if [ -s "$TMP_CERT" ]; then
    openssl crl2pkcs7 -nocrl -certfile "$TMP_CERT" 2>/dev/null |
      openssl pkcs7 -print_certs -noout 2>/dev/null || echo "Could not decode chain."
  else
    echo "Certificate chain was not captured."
  fi
  echo

  echo "[4] Leaf certificate expiry"
  EXPIRY="$(openssl s_client -connect "${HOST}:${PORT}" -servername "${HOST}" </dev/null 2>/dev/null |
      openssl x509 -noout -enddate 2>/dev/null | sed 's/^notAfter=//')"
  if [ -n "$EXPIRY" ]; then
    echo "Certificate expires: ${EXPIRY}"
    if date -j -f "%b %d %T %Y %Z" "$EXPIRY" "+%s" >/dev/null 2>&1; then
      EXP_EPOCH="$(date -j -f "%b %d %T %Y %Z" "$EXPIRY" "+%s")"
      NOW_EPOCH="$(date "+%s")"
      if [ "$EXP_EPOCH" -gt "$NOW_EPOCH" ]; then
        echo "Expiry status: NOT EXPIRED"
      else
        echo "Expiry status: EXPIRED"
      fi
    else
      echo "Expiry status: date comparison unavailable; inspect the date above."
    fi
  else
    echo "Could not retrieve the leaf certificate expiry."
  fi
} | tee "$REPORT"

echo
echo "Report saved to: $(pwd)/$REPORT"
