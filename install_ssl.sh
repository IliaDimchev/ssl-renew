#!/bin/bash

DOMAIN="$1"

ACME="$HOME/.acme.sh/${DOMAIN}_ecc"

uapi SSL install_ssl \
    domain="$DOMAIN" \
    cert=@"$ACME/${DOMAIN}.cer" \
    key=@"$ACME/${DOMAIN}.key" \
    cabundle=@"$ACME/ca.cer"