# =====================================================================
# Hydrate-OneDrive-Here.ps1
#
# Recursively traverses the folder containing this script and attempts
# to read one byte from every file. This causes OneDrive cloud-only
# files to download without modifying them.
# =====================================================================

# Use the folder where this script resides as the root
$RootPath = Split-Path -Parent $MyInvocation.MyCommand.Path

# Log file
$LogFile = Join-Path $RootPath "onedrive-hydrate-log.txt"

"======================================================" | Out-File $LogFile -Encoding UTF8
"OneDrive Hydration Started: $(Get-Date)" | Add-Content $LogFile
"Root Folder: $RootPath" | Add-Content $LogFile
"======================================================" | Add-Content $LogFile

Write-Host ""
Write-Host "Hydrating OneDrive files under:"
Write-Host "  $RootPath"
Write-Host ""

$Processed = 0
$Succeeded = 0
$Failed = 0

Get-ChildItem -Path $RootPath -File -Recurse -Force -ErrorAction SilentlyContinue |
ForEach-Object {

    $File = $_.FullName
    $Processed++

    # Skip this script and the log file
    if ($File -eq $PSCommandPath -or $File -eq $LogFile) {
        return
    }

    try {
        Write-Host "[$Processed] $File"

        $Stream = [System.IO.File]::Open(
            $File,
            [System.IO.FileMode]::Open,
            [System.IO.FileAccess]::Read,
            [System.IO.FileShare]::ReadWrite
        )

        # Reading a single byte is enough to trigger hydration
        $null = $Stream.ReadByte()

        $Stream.Close()
        $Stream.Dispose()

        $Succeeded++
        "OK      : $File" | Add-Content $LogFile
    }
    catch {
        $Failed++
        "FAILED  : $File" | Add-Content $LogFile
        "          $($_.Exception.Message)" | Add-Content $LogFile
    }
}

"" | Add-Content $LogFile
"======================================================" | Add-Content $LogFile
"Finished : $(Get-Date)" | Add-Content $LogFile
"Processed: $Processed" | Add-Content $LogFile
"Succeeded: $Succeeded" | Add-Content $LogFile
"Failed   : $Failed" | Add-Content $LogFile
"======================================================" | Add-Content $LogFile

Write-Host ""
Write-Host "==============================================="
Write-Host "Hydration Complete"
Write-Host "Files Processed : $Processed"
Write-Host "Succeeded       : $Succeeded"
Write-Host "Failed          : $Failed"
Write-Host "Log             : $LogFile"
Write-Host "==============================================="