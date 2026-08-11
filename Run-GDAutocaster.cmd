@echo off
REM Runs GDAutocaster from source using an installed AutoHotkey v1.1.
REM Requires AutoHotkey v1.1 (https://www.autohotkey.com/). Drop a .ini onto this
REM file, or pass one as an argument, to skip the config file-picker.
cd /d "%~dp0"
start "" "src\GDAutocaster.ahk" %*
