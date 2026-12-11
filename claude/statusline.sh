#!/bin/sh
input=$(cat)

model=$(echo "$input" | jq -r '.model.display_name')
used=$(echo "$input" | jq -r '.context_window.used_percentage // empty')
rate=$(echo "$input" | jq -r '.rate_limits.five_hour.used_percentage // empty')
reset_at=$(echo "$input" | jq -r '.rate_limits.five_hour.resets_at // empty')
week=$(echo "$input" | jq -r '.rate_limits.seven_day.used_percentage // empty')
effort=$(echo "$input" | jq -r '.effort.level // empty')

color_pct() {
  n=$(printf "%.0f" "$1")
  if [ "$n" -ge 80 ]; then c=31; elif [ "$n" -ge 50 ]; then c=33; else c=0; fi
  printf '\033[%sm%s%%\033[0m' "$c" "$n"
}

# Context window usage
if [ -n "$used" ]; then
  ctx_part=" ctx:$(color_pct "$used")"
else
  ctx_part=""
fi

# Model rate-limit usage (5-hour window) + time left until reset
if [ -n "$rate" ]; then
  time_left_part=""
  if [ -n "$reset_at" ]; then
    now=$(date -u +%s)
    if [ "$reset_at" -gt "$now" ] 2>/dev/null; then
      diff=$(( reset_at - now ))
      hours=$(( diff / 3600 ))
      mins=$(( (diff % 3600) / 60 ))
      if [ "$hours" -gt 0 ]; then
        time_left_part=$(printf " %dh%02dm" "$hours" "$mins")
      else
        time_left_part=$(printf " %dm" "$mins")
      fi
    fi
  fi
  rate_part=" usage:$(color_pct "$rate")${time_left_part}"
else
  rate_part=""
fi

# 7-day rate-limit usage
if [ -n "$week" ]; then
  week_part=" week:$(color_pct "$week")"
else
  week_part=""
fi

# Effort
if [ -n "$effort" ]; then
  case "$effort" in
    low) c=32 ;;
    medium) c=36 ;;
    high) c=33 ;;
    xhigh) c=35 ;;
    *) c=31 ;;
  esac
  effort_part=$(printf ' effort:\033[%sm%s\033[0m' "$c" "$effort")
else
  effort_part=""
fi

printf "%s%s%s%s%s" "$model" "$ctx_part" "$rate_part" "$week_part" "$effort_part"
