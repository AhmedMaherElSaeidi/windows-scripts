@echo off
setlocal enabledelayedexpansion

:: Ask the user for directory paths
echo --- Comparing Directories Interface ---
set /p dir1="Enter the path of the first (recent) directory: "
set /p dir2="Enter the path of the second (old) directory: "
set /p dir3="Enter the path of the third directory (output): "

:: Create the third directory if it doesn't exist
if not exist "%dir3%" mkdir "%dir3%"

:: Compare files in dir1 with dir2 and copy only the missing ones to dir3
echo Comparing directories and copying missing files...

for /r "%dir1%" %%a in (*) do (
    set "relative_path=%%a"
    set "relative_path=!relative_path:%dir1%=!"
    
    if not exist "%dir2%!relative_path!" (
        echo Copying file: %%a to %dir3%!relative_path!
        
        :: Create parent directories if they don’t exist
        if not exist "%dir3%!relative_path!\.." mkdir "%dir3%!relative_path!\.."
        
        :: Copy the missing file
        copy "%%a" "%dir3%!relative_path!" >nul
    )
)

echo Done!
pause
