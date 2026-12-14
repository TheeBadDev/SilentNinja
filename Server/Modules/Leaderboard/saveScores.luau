const savePlayerScore = require(script.Parent.savePlayerScore)


return function(dataStore: OrderedDataStore, players: { Player }, fetchData: (player: Player) -> number)
	for _, player in players do
		savePlayerScore(dataStore, player, fetchData)
	end
end
