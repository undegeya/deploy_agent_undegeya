#!/bin/bash

# ==============================
# Automated Project Bootstrapper
# Student Attendance Tracker
# ==============================

PROJECT_NAME=""
PROJECT_DIR=""

cleanup_and_archive() {
    echo ""
    echo "Interrupt detected."
	LAST_DIR=$(ls -td attendance_tracker_* 2>/dev/null | head -1)
	if [ -n "$LAST_DIR" ] && [ -d "$LAST_DIR" ]; then

	ARCHIVE_NAME="${LAST_DIR}_archive.tar.gz"

	echo "Creating archive..."

        tar -czf "$ARCHIVE_NAME" "$LAST_DIR"

        echo "Archive created: $ARCHIVE_NAME"

        rm -rf "$LAST_DIR"

        echo "Incomplete project directory removed."
	else
	echo "No project directory found to archive."

	fi

	exit 1
}

trap cleanup_and_archive SIGINT

echo "====================================="
echo " Student Attendance Tracker Setup"
echo "====================================="
echo ""

read -p "Enter project identifier: " PROJECT_NAME

PROJECT_DIR="attendance_tracker_${PROJECT_NAME}"

if [ -d "$PROJECT_DIR" ]; then
    echo "Error: Directory already exists."
    exit 1
fi

mkdir -p "$PROJECT_DIR/Helpers"
mkdir -p "$PROJECT_DIR/reports"

if [ $? -ne 0 ]; then
    echo "Failed to create directories."
    exit 1
fi

echo "Directories created."

# Copy source files

cp source_files/attendance_checker.py "$PROJECT_DIR/"
cp source_files/assets.csv "$PROJECT_DIR/Helpers/"
cp source_files/config.json "$PROJECT_DIR/Helpers/"
cp source_files/reports.log "$PROJECT_DIR/reports/"

# Create image placeholder
touch "$PROJECT_DIR/image.png"

echo "Files copied."

echo ""
read -p "Would you like to update attendance thresholds? (yes/no): " choice

if [[ "$choice" == "yes" || "$choice" == "y" ]]; then

    while true
    do
        read -p "Enter Warning Threshold (%): " warning

        if [[ "$warning" =~ ^[0-9]+$ ]]; then
            break
        else
            echo "Please enter a valid number."
        fi
    done

    while true
    do
        read -p "Enter Failure Threshold (%): " failure

        if [[ "$failure" =~ ^[0-9]+$ ]]; then
            break
        else
            echo "Please enter a valid number."
        fi
    done

    CONFIG_FILE="$PROJECT_DIR/Helpers/config.json"

    sed -i "s/\"warning_threshold\": *[0-9]*/\"warning_threshold\": $warning/" "$CONFIG_FILE"

    sed -i "s/\"failure_threshold\": *[0-9]*/\"failure_threshold\": $failure/" "$CONFIG_FILE"

    echo "Configuration updated."
fi

echo ""
echo "Running Environment Health Check..."
echo ""

if python3 --version > /dev/null 2>&1
then
    echo "Python3 detected:"
    python3 --version
else
    echo "WARNING: Python3 is not installed."
fi

echo ""

if [ -f "$PROJECT_DIR/attendance_checker.py" ] &&
   [ -f "$PROJECT_DIR/Helpers/assets.csv" ] &&
   [ -f "$PROJECT_DIR/Helpers/config.json" ] &&
   [ -f "$PROJECT_DIR/reports/reports.log" ] &&
   [ -f "$PROJECT_DIR/image.png" ]
then
    echo "Directory structure verification PASSED."
else
    echo "Directory structure verification FAILED."
    exit 1
fi

echo ""
echo "Project setup completed successfully."
