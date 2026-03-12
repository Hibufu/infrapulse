#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

source "$SCRIPT_DIR/ui.sh"
source "$SCRIPT_DIR/checks_local.sh"
source "$SCRIPT_DIR/scoring.sh"

parse_ui_args "$@"

NODE="$(get_node_name)"
MODE="local"
CPU="$(get_cpu_usage)"
RAM="$(get_ram_usage)"
DISK="$(get_disk_usage)"
NET="$(get_network_status)"
DOCKER="$(get_docker_status)"
UPTIME="$(get_uptime_pretty)"

SCORE="$(calculate_score "$CPU" "$RAM" "$DISK" "$NET" "$DOCKER")"
STATUS="$(get_global_status "$SCORE")"
SCAN_MESSAGE="$(get_scan_message "$STATUS")"

print_header "$NODE" "$MODE" "$SCORE"

print_metric_bar "cpu" "$CPU"
print_metric_bar "ram" "$RAM"
print_metric_bar "disk" "$DISK"
print_metric_text "net" "$NET"
print_metric_text "docker" "$DOCKER"
print_metric_text "uptime" "$UPTIME"

print_section "scan"
print_metric_text "ok" "$SCAN_MESSAGE"

print_section "advice"
while IFS= read -r advice_line; do
  [[ -n "$advice_line" ]] && print_advice_line "$advice_line"
done < <(build_advice "$CPU" "$RAM" "$DISK" "$NET" "$DOCKER")
