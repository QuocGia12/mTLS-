#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

openssl s_server \
  -accept 8443 \
  -cert "$SCRIPT_DIR/server.crt" \
  -key "$SCRIPT_DIR/server.key" \
  -CAfile "$SCRIPT_DIR/rootCA.crt" \
  -Verify 1 \
  -verify_return_error \
  -www
