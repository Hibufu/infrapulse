#!/usr/bin/env bash

calculate_score() {
  local cpu="$1"
  local ram="$2"
  local disk="$3"
  local net="$4"
  local docker="$5"

  local score=100

  (( cpu >= 85 )) && score=$((score - 20))
  (( cpu >= 70 && cpu < 85 )) && score=$((score - 10))

  (( ram >= 85 )) && score=$((score - 20))
  (( ram >= 70 && ram < 85 )) && score=$((score - 10))

  (( disk >= 90 )) && score=$((score - 25))
  (( disk >= 75 && disk < 90 )) && score=$((score - 10))

  [[ "$net" == "offline" ]] && score=$((score - 30))
  [[ "$docker" == "stopped" ]] && score=$((score - 10))
  [[ "$docker" == "not installed" ]] && score=$((score - 5))

  (( score < 0 )) && score=0
  echo "$score"
}

get_global_status() {
  local score="$1"
  if (( score >= 80 )); then
    echo "stable"
  elif (( score >= 60 )); then
    echo "degraded"
  else
    echo "critical"
  fi
}

get_scan_message() {
  local status="$1"
  case "$status" in
    stable) echo "no critical issue detected" ;;
    degraded) echo "some resources should be reviewed" ;;
    critical) echo "critical system pressure detected" ;;
    *) echo "status unavailable" ;;
  esac
}

build_advice() {
  local cpu="$1"
  local ram="$2"
  local disk="$3"
  local net="$4"
  local docker="$5"

  if [[ "$docker" == "running" ]]; then
    echo "docker is healthy"
  elif [[ "$docker" == "stopped" ]]; then
    echo "docker is installed but not running"
  else
    echo "docker is not installed on this machine"
  fi

  if (( disk < 75 )); then
    echo "storage headroom is good"
  elif (( disk < 90 )); then
    echo "storage usage is getting high"
  else
    echo "storage is in critical range"
  fi

  if (( cpu < 70 )) && (( ram < 70 )); then
    echo "host load is within normal range"
  else
    echo "host load should be reviewed"
  fi

  if [[ "$net" == "online" ]]; then
    echo "network connectivity looks good"
  else
    echo "network connectivity check failed"
  fi
}
