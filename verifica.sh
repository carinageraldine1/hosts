#!/usr/bin/env bash

cat /etc/hosts | while read -r ip host rest; do
    [[ -z "$ip" || "$ip" == \#* || -z "$host" ]] && continue

    resolved_ips=$(nslookup "$host" 8.8.8.8 2>/dev/null | awk '/^Address:[[:space:]]+/ { print $2 }')

    if [[ -n "$resolved_ips" ]] && ! grep -qx "$ip" <<< "$resolved_ips"; then
        echo "Bogus IP for $host in /etc/hosts!"
    fi
done
