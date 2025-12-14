📂 Assignment 7 – Maven Build Utility

📌 Summary
This assignment involves creating a Bash utility to automate build operations for a Maven-based Java project.

The utility, buildMaven.sh, helps in:

Generating and installing artifacts

Performing static code analysis

Running unit tests and code coverage analysis

Deploying artifacts to a web server (Tomcat)

Optional: Generating documentation and enforcing quality thresholds

The scripts demonstrate the use of Maven commands, static analysis tools, and deployment automation in Bash

⚡ Features Implemented

🔹 Mandatory Features

Generate Artifact

Install Artifact to Local Repository

Static Code Analysis

Unit Testing and Code Coverage

Deploy Artifact to Web Server

🔹 Optional Features

Generate project documentation (e.g., using Maven Javadoc plugin)

Update build definition to fail build if thresholds are not met for:

Checkstyle

FindBugs

PMD

Code Coverage

💡 Notes

Ensure Maven and required static analysis tools are installed on your system.

Default deployment assumes Tomcat is running and accessible.

Optional checks help enforce code quality and test coverage standards.

The utility is extensible to support additional static analysis or test tools

🔗 Reference

Repository: Spring3Hibernate

Main script: buildMaven.sh

Assignment details: question7.txt
