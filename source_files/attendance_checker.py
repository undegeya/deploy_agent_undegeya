import json

with open("Helpers/config.json") as file:
    config = json.load(file)

print("Attendance Tracker")
print("Warning Threshold:", config["warning_threshold"])
print("Failure Threshold:", config["failure_threshold"])
