#!/bin/bash
template=$1
shift
content=$(cat "$template")

for arg in "$@"; do
  key=${arg%%=*}
  val=${arg#*=}
  content=$(echo "$content" | sed "s/{{${key}}}/$val/g")
done

echo "$content"