const TEXT_FORMAT = "Leaderboard Refreshes Every %d Seconds"


return function(label: TextLabel?, seconds: number)
	if not label then return end
	label.Text = string.format(TEXT_FORMAT, seconds)
end
