#!/bin/bash

USAGE_MESSAGE="usage: $0 [--region | --monitor | --full]"

case "$1" in
  --region)
    grim -l 0 -g "$(slurp)" - | wl-copy
    exit 1
  ;;

  --monitor)
    grim -l 0 -o "$2" - | wl-copy
  ;;

  --full)
    grim -l 0 - | wl-copy
  ;;

  *)
    echo "$USAGE_MESSAGE"
    exit 1
  ;;
esac
