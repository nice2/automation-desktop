' Starts the bot with no console window at all: runs start.bat hidden.
' Compile errors still open in Notepad (see start.bat).
Set shell = CreateObject("WScript.Shell")
folder = CreateObject("Scripting.FileSystemObject").GetParentFolderName(WScript.ScriptFullName)
shell.Run "cmd /c """"" & folder & "\start.bat""""", 0, False
