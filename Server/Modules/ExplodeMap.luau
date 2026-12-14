
const ReplicatedStorage = game:GetService("ReplicatedStorage")
const CollectionService = game:GetService("CollectionService")
const Players = game:GetService("Players")
const ServerScriptService = game:GetService("ServerScriptService")


const RoundService = require(ServerScriptService.Server.Services.RoundService)

const HasAliveHumanoid = require(ReplicatedStorage.Shared.Modules.Character.HasAliveHumanoid)
const SoundUtil = require(ReplicatedStorage.Shared.Utils.SoundUtil)
const TagEnums = require(ReplicatedStorage.Shared.Enums.TagEnums)


const Sound = ReplicatedStorage.Assets.Sounds.SFX.Buzzer


local DELAY = 1.6


local function showbombDecale(square: BasePart)
	const decal = square:FindFirstChildWhichIsA('Decal') :: Decal
	decal.Transparency = 0

	square.BrickColor = BrickColor.new('Really red')
end

local function flagAllSqures()
	local allSpuares = CollectionService:GetTagged(TagEnums.SQUARE)
	
	for _, part in allSpuares do
		if not part:IsA('BasePart') then continue end
		part:AddTag(TagEnums.FLAG)
	end
end

local function revealBombs()
	local allSpuares = CollectionService:GetTagged(TagEnums.SQUARE)

	for _, part in allSpuares do
		if not part:IsA('BasePart') then continue end
		part:AddTag(TagEnums.FLAG)
	end
end


local function reavelBombTocuhed(square: BasePart)
	showbombDecale(square)
	SoundUtil.InWorkspace(Sound)
end




local function ExplodingMap(square: BasePart)
	flagAllSqures()
	reavelBombTocuhed(square)
		
	task.wait(DELAY)
	
	revealBombs(revealBombs)
	
	task.wait(DELAY)
	RoundService.Restart()
end


return {
	Fire = ExplodingMap,
}