#!/bin/bash


addLineTop() {
  file="$1"
  line="$2"
  if [ ! -s "$file" ]; then
    echo "$line" > "$file"
  else
    sed -i "1i $line" "$file"
  fi
  echo " Added line at top."
}

addLineBottom() {
  file="$1"
  line="$2"
  echo "$line" >> "$file"
  echo " Added line at bottom."
}

addLineAt() {
  file="$1"
  lineno="$2"
  line="$3"
  sed -i "${lineno}i $line" "$file"
  echo " Added line at $lineno."
}

updateFirstWord() {
  file="$1"
  old="$2"
  new="$3"
  sed -i "0,/$old/s//$new/" "$file"
  echo " Replaced first '$old' with '$new'."
}

updateAllWords() {
  file="$1"
  search="$2"
  replace="$3"
  sed -i "s|$search|$replace|g" "$file"
  echo " Replaced all '$search' with '$replace'."
}

insertWord() {
  file="$1"
  word1="$2"
  word2="$3"
  insert="$4"
  sed -i  "s/\($word1\)[[:space:]]\+\($word2\)/\1 $insert \2/" "$file"
  echo "Inserted '$insert' between '$word1' and '$word2'."
}

deleteLine() {
  file="$1"
  lineno="$2"
  word="${3-}"   # optional
  if [ -z "$word" ]; then
    sed -i "${lineno}d" "$file"
    echo " Deleted line $lineno."
  else
    sed -i "/$word/d" "$file"
    echo " Deleted line containing '$word'."
  fi
}

showFile() {
  file="$1"
  cat "$file"
}


command="$1"
file="$2"

case "$command" in
  addLineTop)      addLineTop "$file" "$3" ;;
  addLineBottom)   addLineBottom "$file" "$3" ;;
  addLineAt)       addLineAt "$file" "$3" "$4" ;;
  updateFirstWord) updateFirstWord "$file" "$3" "$4" ;;
  updateAllWords)  updateAllWords "$file" "$3" "$4" ;;
  insertWord)      insertWord "$file" "$3" "$4" "$5" ;;
  deleteLine)      deleteLine "$file" "$3" "$4" ;;
  show)            showFile "$file" ;;
  *) echo "Unknown command: $command" ;;
esac
