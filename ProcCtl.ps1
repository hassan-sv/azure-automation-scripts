# ---------------------------------------------------------
# Script: ProcCtl.ps1
# Description: A tool to check status or stop system processes.
# This version is written in English for a beginner level.
# ---------------------------------------------------------

# 1. CHECK FOR CORRECT NUMBER OF ARGUMENTS
# The script needs exactly 2 arguments to work.
if ($args.Count -ne 2) {
    Write-Host "Error: You must provide 2 arguments." -ForegroundColor Red
    Write-Host "Usage: .\ProcCtl.ps1 (status/stop) (ProcessName/PID)" -ForegroundColor Yellow
    exit
}

# Assign the arguments to easy-to-read variables
$action = $args[0].ToLower()
$target = $args[1]

# Check if the user entered a number (PID) or text (Name)
# This is a requirement for the VG grade.
$isPid = $target -as [int]

# 2. CHECK IF THE PROCESS EXISTS (VG Requirement using Try/Catch)
# We use -ErrorAction Stop to force the script into the Catch block if it fails.
try {
    if ($isPid) {
        # Search using the ID number
        $processData = Get-Process -Id $target -ErrorAction Stop
    }
    else {
        # Search using the Name string (supports wildcards like *note*)
        $processData = Get-Process -Name $target -ErrorAction Stop
    }
}
catch {
    # If the process isn't found, this message shows instead of red system text.
    Write-Host "Could not find any process matching: $target" -ForegroundColor Red
    exit
}

# 3. RUN THE SELECTED ACTION
switch ($action) {
    "status" {
        Write-Host "Showing status for: $target" -ForegroundColor Cyan
        $processData # This displays the standard process info table
    }

    "stop" {
        # VG Requirement: Stopping MUST be done using a PID (number).
        if ($isPid) {
            Write-Host "Stopping process ID: $target" -ForegroundColor Yellow
            Stop-Process -Id $target -Confirm
        }
        else {
            # This triggers if the user tried to use a name for the 'stop' action.
            Write-Host "Security Block: A PID (number) is required to stop processes." -ForegroundColor Red
        }
    }

    default {
        Write-Host "Invalid action. Please use 'status' or 'stop'." -ForegroundColor Red
    }
}