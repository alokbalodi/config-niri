#!/usr/bin/env bash

WIDTH=20
OFFSET=0

while true; do
  status=$(playerctl -p playerctld status 2>/dev/null)

  case "$status" in
  Playing) icon="󰏤" ;;
  Paused) icon="󰐊" ;;
  *)
    printf '{"text":"","tooltip":""}\n'
    OFFSET=0
    sleep 0.2
    continue
    ;;
  esac

  artist=$(playerctl -p playerctld metadata xesam:artist 2>/dev/null)
  title=$(playerctl -p playerctld metadata xesam:title 2>/dev/null)

  position=$(playerctl -p playerctld position 2>/dev/null)
  length=$(playerctl -p playerctld metadata mpris:length 2>/dev/null)

  position_sec=${position%.*}
  length_sec=$((length / 1000000))

  format_time() {
    local t=$1
    if [ "$t" -ge 3600 ]; then
      printf "%d:%02d:%02d" \
        $((t / 3600)) \
        $(((t % 3600) / 60)) \
        $((t % 60))
    else
      printf "%02d:%02d" \
        $((t / 60)) \
        $((t % 60))
    fi
  }

  position_fmt=$(format_time "$position_sec")
  length_fmt=$(format_time "$length_sec")

  # Wrap long titles to keep the tooltip narrow.
  # Continuation lines are indented to align with the title.
  wrapped_title=$(printf '%s' "$title" | fold -s -w 45 | sed '2,$s/^/        /')

  display="$icon $artist - $title"

  # Five spaces between repetitions for a smooth marquee.
  scroll_text="${display}     ${display}"

  visible="${scroll_text:$OFFSET:$WIDTH}"

  tooltip=$(printf "%s\n\nArtist: %s\nTitle : %s\n\n%s / %s" \
    "$([ "$status" = "Playing" ] && echo "󰏤 Playing" || echo "󰐊 Paused")" \
    "$artist" \
    "$wrapped_title" \
    "$position_fmt" \
    "$length_fmt")

  printf '{"text":"%s","tooltip":"%s"}\n' \
    "$visible" \
    "$(printf '%s' "$tooltip" | sed ':a;N;$!ba;s/\n/\\n/g')"

  OFFSET=$((OFFSET + 1))

  SCROLL_LEN=$((${#display} + 5))

  if [ "$OFFSET" -ge "$SCROLL_LEN" ]; then
    OFFSET=0
  fi

  sleep 0.3
done
