#!/usr/bin/env bash

NO_COLOR=0

set_styles() {
  if [[ "${NO_COLOR:-0}" == "1" ]]; then
    C_RESET=""
    C_BOLD=""
    C_GREEN=""
    C_YELLOW=""
    C_RED=""
    C_CYAN=""
    C_WHITE=""
    C_DIM=""
  else
    C_RESET="\033[0m"
    C_BOLD="\033[1m"
    C_GREEN="\033[38;5;120m"
    C_YELLOW="\033[38;5;221m"
    C_RED="\033[38;5;203m"
    C_CYAN="\033[38;5;87m"
    C_WHITE="\033[38;5;231m"
    C_DIM="\033[2m"
  fi
}

parse_ui_args() {
  for arg in "$@"; do
    case "$arg" in
      --no-color) NO_COLOR=1 ;;
    esac
  done
  set_styles
}

bar_color() {
  local value="$1"
  if (( value >= 85 )); then
    printf "%b" "$C_RED"
  elif (( value >= 70 )); then
    printf "%b" "$C_YELLOW"
  else
    printf "%b" "$C_GREEN"
  fi
}

status_color() {
  local status="$1"
  case "$status" in
    online|running|stable|ok) printf "%b" "$C_GREEN" ;;
    warning|degraded) printf "%b" "$C_YELLOW" ;;
    offline|critical|stopped|error) printf "%b" "$C_RED" ;;
    *) printf "%b" "$C_WHITE" ;;
  esac
}

draw_bar() {
  local value="$1"
  local total_blocks=10
  local filled=$(( value * total_blocks / 100 ))
  local empty=$(( total_blocks - filled ))
  local color
  color="$(bar_color "$value")"

  printf "%b" "$color"
  for ((i=0; i<filled; i++)); do printf "■"; done
  printf "%b" "$C_DIM"
  for ((i=0; i<empty; i++)); do printf "□"; done
  printf "%b" "$C_RESET"
}

print_header() {
  local node="$1"
  local mode="$2"
  local score="$3"
  local score_color

  if (( score >= 80 )); then
    score_color="$C_GREEN"
  elif (( score >= 60 )); then
    score_color="$C_YELLOW"
  else
    score_color="$C_RED"
  fi

  printf "%bINFRA PULSE%b\n" "$C_CYAN$C_BOLD" "$C_RESET"
  printf "node: %s      mode: %s      score: %b%s%b\n\n" \
    "$node" "$mode" "$score_color" "$score" "$C_RESET"
}

print_metric_bar() {
  local label="$1"
  local value="$2"
  printf "%-10s %3s%%   " "$label" "$value"
  draw_bar "$value"
  printf "\n"
}

print_metric_text() {
  local label="$1"
  local value="$2"
  local color
  color="$(status_color "$value")"
  printf "%-10s %b%s%b\n" "$label" "$color" "$value" "$C_RESET"
}

print_section() {
  printf "\n%b%s%b\n" "$C_WHITE$C_BOLD" "$1" "$C_RESET"
}

print_advice_line() {
  printf "· %s\n" "$1"
}
