const PlayerKey = require(script.Parent.PlayerKey)


const LOG_PREFIX = "[Leaderboard]"


local function isValidScore(value: unknown): boolean
	return typeof(value) == "number" and value == value and math.abs(value) ~= math.huge
end


return function(dataStore: OrderedDataStore, player: Player, fetchData: (player: Player) -> number)
	const fetched, value = pcall(fetchData, player)
	if not fetched then
		warn(`{LOG_PREFIX} FetchData errored for {player.Name}: {value}`)
		return
	end
	if not isValidScore(value) then
		warn(`{LOG_PREFIX} FetchData returned {tostring(value)} ({typeof(value)}) for {player.Name}, expected a finite number`)
		return
	end

	const saved, errorMessage = pcall(dataStore.SetAsync, dataStore, PlayerKey.Encode(player.UserId), math.floor(value))
	if not saved then
		warn(`{LOG_PREFIX} Saving {player.Name} to {dataStore.Name} failed: {errorMessage}`)
	end
end
