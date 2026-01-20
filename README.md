# PowerShell Log Cleaner

## Description
This is a simple automation script I created to practice PowerShell scripting. 
It reads a list of directories from a CSV file and deletes old log files based on the "KeepForDays" setting.

## How it works
1. The script imports folder paths and rules from `LogDirectories.csv`.
2. It loops through each folder.
3. It checks the `LastWriteTime` of the files.
4. If a file is older than the specified days, it gets deleted automatically.

## Files
* `LogCleaner.ps1`: The main script.
* `LogDirectories.csv`: Configuration file with paths and retention days.
