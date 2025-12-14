#!/bin/bash


command=$1     
path=$2       
target=$3      
arg4=$4       
arg5=$5       




addDir() {
  mkdir -p "$path/$target"
  echo "Directory created: $path/$target"
}


deleteDir() {
  rm -r "$path/$target"
  echo "Directory deleted: $path/$target"
}


listFiles() {
  echo "Files in $path:"
  find "$path" -maxdepth 1 -type f
}


listDirs() {
  echo "Directories in $path:"
  find "$path" -maxdepth 1 -type d
}


listAll() {
  echo "All contents in $path:"
  ls -la "$path"
}



addFile() {
  filepath="$path/$target"
  echo "${arg4:-}" > "$filepath"
  echo "File created: $filepath"
}


addContentToFile() {
  echo "$arg4" >> "$path/$target"
  echo "Content appended to file: $path/$target"
}


addContentToFileBegining() {
  tempfile=$(mktemp)
  echo "$arg4" > "$tempfile"
  cat "$path/$target" >> "$tempfile"
  mv "$tempfile" "$path/$target"
  echo "Content added at beginning of file: $path/$target"
}


showFileBeginingContent() {
  head -n "$arg4" "$path/$target"
}


showFileEndContent() {
  tail -n "$arg4" "$path/$target"
}


showFileContentAtLine() {
  linenum="$arg4"
  head -n "$linenum" "$path/$target" | tail -n 1
}


showFileContentForLineRange() {
  start="$arg4"
  end="$arg5"
  total=$((end - start + 1))
  head -n "$end" "$path/$target" | tail -n "$total"
}


moveFile() {
  mv "$path" "$target"
  echo "File moved from $path to $target"
}


copyFile() {
  cp "$path" "$target"
  echo "File copied from $path to $target"
}


clearFileContent() {
  > "$path/$target"
  echo "File content cleared: $path/$target"
}


deleteFile() {
  rm "$path/$target"
  echo "File deleted: $path/$target"
}


case $command in

  addDir) addDir ;;
  deleteDir) deleteDir ;;
  listFiles) listFiles ;;
  listDirs) listDirs ;;
  listAll) listAll ;;
  
 
  addFile) addFile ;;
  addContentToFile) addContentToFile ;;
  addContentToFileBegining) addContentToFileBegining ;;
  showFileBeginingContent) showFileBeginingContent ;;
  showFileEndContent) showFileEndContent ;;
  showFileContentAtLine) showFileContentAtLine ;;
  showFileContentForLineRange) showFileContentForLineRange ;;
  moveFile) moveFile ;;
  copyFile) copyFile ;;
  clearFileContent) clearFileContent ;;
  deleteFile) deleteFile ;;
  
  
  *)
    echo "Invalid command: $command"
    echo "Usage examples:"
    echo "./FileManager.sh addDir /tmp dir1"
    echo "./FileManager.sh deleteDir /tmp dir1"
    echo "./FileManager.sh listFiles /tmp"
    echo "./FileManager.sh addFile /tmp file1.txt 'Hello'"
    echo "./FileManager.sh addContentToFile /tmp file1.txt 'More text'"
    echo "./FileManager.sh showFileBeginingContent /tmp file1.txt 3"
    echo "./FileManager.sh moveFile /tmp/file1.txt /home/user/file1.txt"
    ;;
esac
