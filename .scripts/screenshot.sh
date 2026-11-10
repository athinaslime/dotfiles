#!/bin/bash

USAGE_MESSAGE="usage: $0 [--region | --monitor | --full]"

case "$1" in
  --region)
    grim -g "$(slurp)" - | wl-copy
    exit 1
  ;;

  --monitor)
    grim -o "$2" - | wl-copy
  ;;

  --full)
    grim - | wl-copy
  ;;

  *)
    echo "$USAGE_MESSAGE"
    exit 1
  ;;
esac
