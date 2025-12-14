📂 Assignment 4 – otssh Utility (Linux Shell Script)

📌 Summary

The otssh utility is a custom Bash tool to manage SSH connections effortlessly.

It allows you to:

➕ Add SSH connections

📜 List SSH connections

🔄 Update existing SSH connections

❌ Delete SSH connections

🔗 Connect to SSH servers using saved configurations

This utility simplifies managing multiple SSH servers without remembering usernames, ports, or key files.

⚡ Features Implemented

➕ Add SSH Connection

Add a new server connection with optional port and SSH key.

📜 List SSH Connections

List all added servers:

🔄 Update SSH Connection

Update settings for an existing connection:

❌ Delete SSH Connection

Remove a saved server connection:

🔗 Connect to Server

Connect to a saved server using its stored configuration:

💻 Usage

Make the script executable:

💡 Notes

🔑 SSH key support is included for password-less connections.

📌 Default port is 22 if not specified.

⚠️ Connecting to a server that does not exist in the database will show an error.

🛠️ All connections are stored locally for easy retrieval and management.

🔗 Reference

Main script: otssh

Assignment details: question4.txt
