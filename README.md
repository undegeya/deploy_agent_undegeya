# Student Attendance Tracker Deployment Agent

## Repository Name

deploy_agent_yourgithubusername

## Description

This project automates the deployment of a Student Attendance Tracker using a shell script.

The script:

- Creates the required project structure
- Copies application files
- Updates attendance thresholds
- Validates Python installation
- Handles user interruption using SIGINT
- Archives incomplete work before cleanup

## Running the Script

Make the script executable:

```bash
chmod +x setup_project.sh
```

Run:

```bash
./setup_project.sh
```

## Archive Feature

During execution, press:

```bash
CTRL + C
```

The script will:

1. Catch the SIGINT signal
2. Create an archive

```bash
attendance_tracker_<name>_archive.tar.gz
```

3. Delete the incomplete project directory

This keeps the workspace clean while preserving progress.

## Health Check

The script verifies:

```bash
python3 --version
```

and validates that all required files and folders exist.

## Author

Your Name
