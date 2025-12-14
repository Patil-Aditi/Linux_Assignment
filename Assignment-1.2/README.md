# 📂 Assignment 1.2 – FileManager Utility (Linux Shell Script)

## 📌 Summary

This assignment involved building a **FileManager.sh** utility in Bash that automates everyday **Linux file and directory operations**. The script works as a mini file system manager, enabling creation, deletion, movement, and content manipulation of files and directories — all without using `sed` or text editors.

It demonstrates the power of **Linux basic commands** (`mkdir`, `rmdir`, `ls`, `cp`, `mv`, `cat`, `head`, `tail`, `echo`) combined with shell scripting logic to create a reusable tool.

---

## ⚡ Features Implemented

### 📁 Directory Operations

- Create directory under a given path
- Delete directory
- List all files in a directory
- List only directories
- List all (files + directories)

### 📄 File Operations

- Create a new file (with or without initial content)
- Add content at the **end** of a file
- Add content at the **beginning** of a file
- Show **top n lines** of a file
- Show **last n lines** of a file
- Display content of a **specific line number**
- Display content in a **line number range**
- Move file (rename or relocate)
- Copy file (rename or duplicate)
- Clear file content
- Delete file

---

## 🛠️ Example Usage

```bash
./FileManager.sh addDir /tmp dir1
./FileManager.sh listFiles /tmp
./FileManager.sh addFile /tmp/dir1 file1.txt "Initial Content"
./FileManager.sh addContentToFile /tmp/dir1 file1.txt "Additional Content"
./FileManager.sh showFileBeginingContent /tmp/dir1 file1.txt 5
./FileManager.sh moveFile /tmp/dir1/file1.txt /tmp/dir2/
./FileManager.sh deleteFile /tmp/dir1 file1.txt
```
