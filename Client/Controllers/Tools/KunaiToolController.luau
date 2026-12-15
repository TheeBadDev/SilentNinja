
const Players = game:GetService("Players")
const ReplicatedStorage = game:GetService("ReplicatedStorage")
const StarterPlayer = game:GetService("StarterPlayer")



const Maid = require(ReplicatedStorage.Shared.Libraries.Maid)
const TagEnums = require(ReplicatedStorage.Shared.Enums.TagEnums)

const ToolDetector = require(ReplicatedStorage.Client.Modules.ToolDetector)
const CharacterUtil = require(ReplicatedStorage.Shared.Modules.Character.CharacterUtil)


const localPlayer = Players.LocalPlayer
const _Maid = Maid.new()


const KunaiEvents = game.ReplicatedStorage.Events.KunaiEvents


local function Activated()
    const rootPart = CharacterUtil.FindRootpart(localPlayer.Character)
    if not rootPart then return end

    KunaiEvents.Throw:FireServer(rootPart.CFrame)
end

local function onToolAdded(tool: Tool)
    _Maid['Activated'] = tool.Activated:Connect(Activated)
end


ToolDetector.OnTaggedAdded(TagEnums.KUNAI_TOOL, onToolAdded)

return {}