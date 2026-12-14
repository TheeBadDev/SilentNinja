const Players = game:GetService("Players")


const UNKNOWN_NAME = "Unknown"


const cache: { [number]: string } = {}


return function(userId: number): string
	if cache[userId] then
		return cache[userId]
	end

	const success, name = pcall(Players.GetNameFromUserIdAsync, Players, userId)
	if not success then
		return UNKNOWN_NAME
	end

	cache[userId] = name
	return name
end
