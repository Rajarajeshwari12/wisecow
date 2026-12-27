#!/bin/bash
# Alerts when CPU, memory, disk or process count crosses a limit
LOG=health.log
read_cpu() { read -r _ u n s i w q sq st _ < /proc/stat; total=$((u+n+s+i+w+q+sq+st)); idle=$((i+w)); }
read_cpu; t1=$total; i1=$idle; sleep 1; read_cpu
cpu=$((100 * ((total-t1) - (idle-i1)) / (total-t1)))
mem=$(free | awk '/Mem:/ {printf "%d", ($2-$7)*100/$2}')
disk=$(df -P / | awk 'NR==2 {print $5+0}')
procs=$(ps -e --no-headers | wc -l)
check() {
  if [ "$2" -gt "$3" ]; then s=ALERT; else s=OK; fi
  echo "$(date '+%F %T') $s $1=$2 (limit $3)" | tee -a "$LOG"
}
check CPU_percent "$cpu" "${CPU_LIMIT:-80}"
check Memory_percent "$mem" "${MEM_LIMIT:-80}"
check Disk_percent "$disk" "${DISK_LIMIT:-80}"
check Processes "$procs" "${PROC_LIMIT:-300}"
echo "Top processes by CPU:"; ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -6
