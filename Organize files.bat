@echo off
setlocal enabledelayedexpansion

:: Prompt user for the directory path
set /p "source=Enter the directory path: "
if not exist "%source%" (
    echo The specified directory does not exist.
    pause
    exit /b
)

:: Define the destination directory where files will be organized
set "dest=%source%\Organized"

:: Recursively process all files within the specified directory
for /r "%source%" %%F in (*) do (
    set "filename=%%~nxF"
    set "ext=%%~xF"
    
    :: Remove the leading dot from the extension
    set "ext=!ext:.=!"
    
    :: Skip files without an extension
    if not "!ext!"=="" (
        set "extDir=%dest%\!ext!"
        
        :: Create extension-based directory if it doesn’t exist
        if not exist "!extDir!" mkdir "!extDir!"
        
        :: Move the file to the corresponding directory
        move "%%F" "!extDir!\!filename!"
    )
)

echo Files have been organized in "%dest%".
pause
