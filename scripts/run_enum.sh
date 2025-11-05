#!/bin/bash
# Uso: ./run_enum.sh TARGET_IP
TARGET="$1"
if [[ -z "$TARGET" ]]; then
  echo "Uso: $0 TARGET_IP"
  exit 1
fi
echo "Nmap SMB discovery..."
nmap -sV -p 139,445 --script smb-os-discovery,smb-enum-shares,smb-enum-users $TARGET
echo
echo "enum4linux (completo)..."
enum4linux -a $TARGET
