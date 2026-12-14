set stateFile to "/tmp/last_hidden_app.txt"

tell application "System Events"
	set frontProc to first application process whose frontmost is true
	set frontName to name of frontProc
end tell

set savedName to ""
try
	set savedName to do shell script "cat " & quoted form of stateFile
end try

if savedName is not "" then
	tell application "System Events"
		if exists process savedName then
			if not (visible of process savedName) then
				do shell script "rm -f " & quoted form of stateFile
				set visible of process savedName to true
				set frontmost of process savedName to true
				return
			end if
		end if
	end tell
end if

if frontName is not "Finder" then
	do shell script "printf %s " & quoted form of frontName & " > " & quoted form of stateFile
	tell application "System Events"
		set visible of process frontName to false
	end tell
end if
