
const Players = game:GetService("Players")
const ReplicatedStorage = game:GetService("ReplicatedStorage")
const ServerScriptService = game:GetService("ServerScriptService")


const TagEnums = require(ReplicatedStorage.Shared.Enums.TagEnums)
const HasAliveHumanoid = require(ReplicatedStorage.Shared.Modules.Character.HasAliveHumanoid)
const RoundService = require(ServerScriptService.Server.Services.RoundService)
const revealSquares = require(script.revealSquares)


local function getRemainingSquares(): number
	const folder = workspace.MapAssets.Squares
	const squares = folder:QueryDescendants(`BasePart:not(.{TagEnums.BOMB})`) :: {BasePart}
	return #squares
end


local function checkIfGameWon()
	const remainingSquares = getRemainingSquares()
	if remainingSquares ~= 0 then return end
	RoundService.GameWon()
end



return function(square: BasePart): () -> ()
	

	local connection: RBXScriptConnection = square.Touched:Connect(function(hit: BasePart)
		const character = HasAliveHumanoid.Fire(hit.Parent)
		if not character or not Players:GetPlayerFromCharacter(character) then return end
		
		revealSquares(square)
		checkIfGameWon()
	end)

	return function()
		connection:Disconnect()
		connection = nil
	end
end
