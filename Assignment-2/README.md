# 👥 Assignment 2 – UserManager Utility (Linux Shell Script)

## 📌 Summary

This assignment focuses on building a **UserManager.sh** utility in Bash that simulates **team and user management** in a Linux environment.  
It automates creation of **teams (groups)**, **users**, and manages **permissions & access controls** in a structured way, following real-world **Linux user management policies**.

---

## ⚡ Core Features

### 👥 Team Management

- ➕ Add a new team (group)
- ❌ Delete a team
- 📜 List all teams

### 👤 User Management

- ➕ Add a new user under a specific team
- ❌ Delete a user
- 🔄 Change user shell
- 🔑 Change user password
- 📜 List all users

### 📂 Directory & Permission Rules

- Each user gets a **home directory** `/home/<username>`
- Inside home directory:
  - `team/` → shared with **same team members** (full access)
  - `ninja/` → shared with **all ninjas** (full access across teams)
- Permissions:
  - **User** → full (read, write, execute) on own home
  - **Same team members** → read & execute on each other’s home
  - **Others** → only execute permission on home

---

## 🛠️ Example Usage

```bash
# Team Operations
./UserManager.sh addTeam amigo
./UserManager.sh addTeam unixkings
./UserManager.sh delTeam amigo
./UserManager.sh ls Team

# User Operations
./UserManager.sh addUser Rakesh amigo
./UserManager.sh addUser Sandeep unixkings
./UserManager.sh delUser Rakesh
./UserManager.sh ls User

# User Updates
./UserManager.sh changeShell Sandeep /bin/bash
./UserManager.sh changePasswd Sandeep

/home
  ├── Rakesh
  │    ├── team
  │    └── ninja
  └── Sandeep
       ├── team
       └── ninja


💡 Notes

No manual useradd or groupadd commands were directly used — handled within the script.
Ensured permission consistency using chmod, chown, and setfacl.
Modular design → Easy to extend for more team/user policies.
Password and shell changes simulated using Linux commands (passwd, chsh).


🎯 Learning Outcomes

Deep understanding of Linux users, groups, and permissions.
Implemented collaborative team environments with controlled access.
Practical exposure to chmod, chown, setfacl, and shell scripting.
Learned how to automate user lifecycle management in Linux.


🔗 Reference

Main script: UserManager.sh
Assignment details: question2.txt
```
