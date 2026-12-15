
const Players = game:GetService("Players")
const ReplicatedStorage = game:GetService("ReplicatedStorage")


const Hitbox = require(ReplicatedStorage.Client.Modules.Hitbox)
const ToolDetector = require(ReplicatedStorage.Client.Modules.ToolDetector)
const TagEnums = require(ReplicatedStorage.Shared.Enums.TagEnums)
const CharacterUtil = require(ReplicatedStorage.Shared.Modules.Character.CharacterUtil)


const localPlayer = Players.LocalPlayer



local function HandleHitResults(results: Hitbox.Results)
    print(results)
end

local function Activated()
    const character = CharacterUtil.Character(localPlayer.Character)
    if not character then return end

    const hitResults = Hitbox.Create({
        Character = character
    })

    HandleHitResults(hitResults)
end

local function onToolAdded(tool: Tool)
    tool.Activated:Connect(Activated)
end


ToolDetector.OnTaggedAdded(TagEnums.SWORD_TOOL, onToolAdded)


return {}