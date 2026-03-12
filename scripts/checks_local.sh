#!/usr/bin/env bash

get_node_name() {
  hostname 2>/dev/null || echo "unknown-node"
}

get_uptime_pretty() {
  uptime | sed 's/.*up \([^,]*, [^,]*\), .*/\1/' 2>/dev/null || echo "unknown"
}

get_cpu_usage() {
  if [[ "$(uname)" == "Darwin" ]]; then
    top -l 2 -n 0 2>/dev/null | grep "CPU usage" | tail -n 1 | awk '{print int($3)}'
  else
    top -bn1 2>/dev/null | awk '/Cpu\(s\)/ {print int($2 + $4)}'
  fi
}

get_ram_usage() {
  if [[ "$(uname)" == "Darwin" ]]; then
    local total used
    total=$(vm_stat | awk '
      /Pages free/ {free=$3}
      /Pages active/ {active=$3}
      /Pages inactive/ {inactive=$3}
      /Pages speculative/ {spec=$3}
      /Pages wired down/ {wired=$4}
      END {
        gsub("\\.","",free)
        gsub("\\.","",active)
        gsub("\\.","",inactive)
        gsub("\\.","",spec)
        gsub("\\.","",wired)
        print free+active+inactive+spec+wired
      }'
    )
    used=$(vm_stat | awk '
      /Pages active/ {active=$3}
      /Pages wired down/ {wired=$4}
      END {
        gsub("\\.","",active)
        gsub("\\.","",wired)
        print active+wired
      }'
    )
    if [[ -n "$total" && -n "$used" && "$total" -gt 0 ]]; then
      echo $(( used * 100 / total ))
    else
      echo 0
    fi
  else
    free 2>/dev/null | awk '/Mem:/ {print int($3 * 100 / $2)}'
  fi
}

get_disk_usage() {
  df / | awk 'NR==2 {gsub("%","",$5); print $5}' 2>/dev/null || echo 0
}

get_network_status() {
  if ping -c 1 -W 1 1.1.1.1 >/dev/null 2>&1 || ping -c 1 1.1.1.1 >/dev/null 2>&1; then
    echo "online"
  else
    echo "offline"
  fi
}

get_docker_status() {
  if ! command -v docker >/dev/null 2>&1; then
    echo "not installed"
  elif docker info >/dev/null 2>&1; then
    echo "running"
  else
    echo "stopped"
  fi
}
