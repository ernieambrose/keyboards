tell application "Music"
	set tName to name of current track
	set tArtist to artist of current track
	set matches to (every track of library playlist 1 whose name is tName and artist is tArtist)
	repeat with t in matches
		if favorited of t is true then
			set favorited of t to false
			return
		end if
	end repeat
	set favorited of current track to true
end tell
