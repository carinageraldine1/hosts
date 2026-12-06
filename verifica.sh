
#!/usr/bin/env bash

verifica_ip()
{
    host=$1
    ip=$2
    dns=$3

    resolved_ips=$(nslookup "$host" "$dns" 2>/dev/null | awk '/^Name:/ {found=1; next} found && /^Address:/ {print $2}')
    if [[ -n "$resolved_ips" ]] && ! grep -qx "$ip" <<< "$resolved_ips"; then
        return 1
    fi

    return 0
}

cat /etc/hosts | while read -r ip host rest; do
    [[ -z "$ip" || "$ip" == \#* || -z "$host" ]] && continue

    if ! verifica_ip "$host" "$ip" "8.8.8.8"; then
        echo "Bogus IP for $host in /etc/hosts!"
    fi
done

