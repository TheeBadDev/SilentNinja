
const ReplicatedStorage = game:GetService("ReplicatedStorage")
const ServerScriptService = game:GetService("ServerScriptService")
const Players = game:GetService("Players")


const HasAliveHumanoid = require(ReplicatedStorage.Shared.Modules.Character.HasAliveHumanoid)
const ExplodeMap = require(ServerScriptService.Server.Modules.ExplodeMap)


return function(square: BasePart): () -> ()

	local connection: RBXScriptConnection
	
	square.BrickColor = BrickColor.new('Really red')
	
	connection = square.Touched:Connect(function(hit: BasePart)
		const character = HasAliveHumanoid.Fire(hit.Parent)
		if not character or not Players:GetPlayerFromCharacter(character) then return end
		
		connection:Disconnect()
		--ExplodeMap.Fire(square)
	end)

	
	return function()
		connection:Disconnect()
		connection = nil
	end
end