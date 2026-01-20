# Path to the CSV file containing directory configurations
$DirectoryListFilePath ="C:\Scripts\Log_Cleaner\Log_Cleaner\LogDirectories.csv" 

$DirectoryList= Import-Csv -Path $DirectoryListFilePath # Import the CSV data into a variable

    foreach ($Directory in $DirectoryList){  # Loop through each item in the CSV list
       Get-ChildItem -Path $Directory.DirectoryPath -Filter "$($Directory.FileName)*" ` # Get files in the specific path
     | Where-Object LastWriteTime -lt $(Get-Date).AddDays(-$Directory.KeepForDays) ` # Filter by name (only delete files starting with 'Log')
     | Remove-Item -Confirm:$false -Force

    Write-Host "Processed cleanup for: $($Directory.DirectoryPath)" # Output of the script
    }
