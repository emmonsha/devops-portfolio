#!/usr/bin/env bash
set -euo pipefail

# Простой textfile-exporter для Prometheus: пишет метрики в файл, который
# подхватывает node_exporter (textfile collector) или nginx.
output_file="${OUTPUT_FILE:-/var/www/html/metrics}"

mkdir -p "$(dirname "$output_file")"
touch "$output_file"
chmod 644 "$output_file"

write_metrics() {
    # CPU (%) — берём idle со второй строки top и вычитаем из 100
    local cpu_idle cpu_used
    cpu_idle=$(top -bn1 | awk '/^%Cpu/ {print $8}' | tr -d ',')
    cpu_used=$(awk -v idle="${cpu_idle:-0}" 'BEGIN {printf "%.1f", 100 - idle}')

    # Память (MB)
    local mem_free_mb
    mem_free_mb=$(free -b | awk 'NR==2{printf "%.1f", $4/1048576}')

    # Диск (GB)
    local disk_total disk_used disk_free
    read -r _ disk_total disk_used disk_free _ < <(df -B1 / | awk 'NR==2')
    disk_total=$(awk -v v="$disk_total" 'BEGIN{printf "%.2f", v/1073741824}')
    disk_used=$(awk -v v="$disk_used" 'BEGIN{printf "%.2f", v/1073741824}')
    disk_free=$(awk -v v="$disk_free" 'BEGIN{printf "%.2f", v/1073741824}')

    # IOPS (по sda; если устройства нет — 0)
    local iops_read=0 iops_write=0 stats
    stats=$(grep -m1 ' sda ' /proc/diskstats || true)
    if [[ -n "$stats" ]]; then
        iops_read=$(awk '{print $4}' <<<"$stats")
        iops_write=$(awk '{print $8}' <<<"$stats")
    fi

    # Метрики пишем без ведущих пробелов — иначе textfile-формат битый
    cat >"$output_file" <<EOF
# HELP emmonsha_cpu_used CPU usage in percent
# TYPE emmonsha_cpu_used gauge
emmonsha_cpu_used $cpu_used
# HELP emmonsha_mem_free Free memory in MB
# TYPE emmonsha_mem_free gauge
emmonsha_mem_free $mem_free_mb
# HELP emmonsha_disk_total Total disk space in GB
# TYPE emmonsha_disk_total gauge
emmonsha_disk_total $disk_total
# HELP emmonsha_disk_used Used disk space in GB
# TYPE emmonsha_disk_used gauge
emmonsha_disk_used $disk_used
# HELP emmonsha_disk_free Free disk space in GB
# TYPE emmonsha_disk_free gauge
emmonsha_disk_free $disk_free
# HELP emmonsha_iops_read Disk read operations (total)
# TYPE emmonsha_iops_read counter
emmonsha_iops_read $iops_read
# HELP emmonsha_iops_write Disk write operations (total)
# TYPE emmonsha_iops_write counter
emmonsha_iops_write $iops_write
EOF
}

while true; do
    write_metrics
    sleep 3
done
