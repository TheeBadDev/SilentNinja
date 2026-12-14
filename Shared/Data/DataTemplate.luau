local ReplicatedStorage = game:GetService("ReplicatedStorage")

const DataServiceTyped = require(ReplicatedStorage.Shared.Libraries.DataServiceTyped)

type ItemData = {
	health: number,
	dmg: number,
}

local template = {
	Wins = 0,
	Rank = '🔰'
}

return DataServiceTyped({
	template = template,
})