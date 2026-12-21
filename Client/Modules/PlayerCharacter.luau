
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")


local Observers = require(ReplicatedStorage.Shared.Libraries.Observers)
local Signal = require(ReplicatedStorage.Shared.Libraries.Signal)


local CharacterTable = {
	LocalPlayer = Players.LocalPlayer,
	Model = nil,
	Humanoid = nil,
	RootPart = nil,
	Head = nil,

	Added = Signal.new(),
	Died = Signal.new(),
	Removing = Signal.new(),
} :: {
	LocalPlayer: Player,
	Model: Model?,
	Humanoid: Humanoid?,
	RootPart: BasePart?,
	Head: BasePart?,
	Added: Signal.SignalType,
	Died: Signal.SignalType,
	Removing: Signal.SignalType,
	OnAdded: (callback: (character: Model) -> ()) -> Signal.Connection,
}

local function characterAdded(character: Model)
	CharacterTable.Model = character
	CharacterTable.Humanoid = character:WaitForChild('Humanoid',5)
	CharacterTable.RootPart = character:WaitForChild('HumanoidRootPart',5)
	CharacterTable.Head = character:WaitForChild('Head',5)
	CharacterTable.Added:Fire(character)
end

function CharacterTable.OnAdded(callback: (character: Model) -> ())
	if CharacterTable.Model then
		task.spawn(callback, CharacterTable.Model)
	end
	return CharacterTable.Added:Connect(callback)
end

local function characterRemoving(character: Model)
	CharacterTable.Removing:Fire(character)
	CharacterTable.Model = nil
	CharacterTable.Humanoid = nil
	CharacterTable.RootPart = nil
	CharacterTable.Head = nil
end

Observers.observeCharacter(function(player: Player, character: Model)
	if player ~= Players.LocalPlayer then return end
	characterAdded(character)
	
	local diedConnection = CharacterTable.Humanoid.Died:Once(function()
		CharacterTable.Died:Fire(character)
	end)
	
	return function ()
		characterRemoving(character)
		diedConnection:Disconnect()
		diedConnection = nil
	end
end)



return CharacterTable