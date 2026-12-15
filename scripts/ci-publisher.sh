#!/usr/bin/env bash
# Keep the Publisher and its Jekyll child within the hosted runner's memory budget.
set -euo pipefail

: "${RUNNER_TEMP:?This script is for GitHub Actions runners}"
resource_log="$RUNNER_TEMP/ig-build-resources.log"
: > "$resource_log"

snapshot() {
  date -u '+%Y-%m-%dT%H:%M:%SZ'
  free -m
  ps -eo pid,comm,rss --sort=-rss | head -n 8 || true
  if [[ -r /proc/pressure/memory ]]; then
    cat /proc/pressure/memory
  fi
}

# Java's heap limit excludes native memory and the separate Ruby/Jekyll process.
# Keep at least 8 GiB of swap for their overlapping peak; leave 3 GiB of disk free.
snapshot | tee -a "$resource_log"
df -h "$RUNNER_TEMP" | tee -a "$resource_log"
swap_kib=$(awk '/^SwapTotal:/ {print $2}' /proc/meminfo)
target_swap_kib=$((8 * 1024 * 1024))
if (( swap_kib < target_swap_kib )); then
  additional_mib=$(((target_swap_kib - swap_kib + 1023) / 1024))
  available_mib=$(df -m --output=avail "$RUNNER_TEMP" | tail -n 1 | tr -d ' ')
  if (( available_mib < additional_mib + 3072 )); then
    echo "::error::Not enough disk for ${additional_mib} MiB of build swap and a 3 GiB reserve."
    exit 1
  fi
  swap_file=$(mktemp "$RUNNER_TEMP/dhp-ig-swap.XXXXXX")
  chmod 600 "$swap_file"
  sudo fallocate -l "${additional_mib}M" "$swap_file"
  sudo mkswap "$swap_file"
  sudo swapon "$swap_file"
fi
swapon --show | tee -a "$resource_log"

# Stream whole-machine memory and process RSS, not just the Java heap.
# The stream remains in the job log even if the VM cannot upload an artifact.
(
  while true; do
    snapshot
    sleep 15
  done
) > >(tee -a "$resource_log") 2>&1 &
monitor_pid=$!

cleanup() {
  status=$?
  trap - EXIT
  kill "$monitor_pid" 2>/dev/null || true
  wait "$monitor_pid" 2>/dev/null || true
  snapshot | tee -a "$resource_log" || true
  if (( status != 0 )); then
    sudo dmesg --ctime | tail -n 40 | tee -a "$resource_log" || true
  fi
  exit "$status"
}
trap cleanup EXIT
trap 'exit 143' TERM
trap 'exit 130' INT

java -jar input-cache/publisher.jar "$@"
