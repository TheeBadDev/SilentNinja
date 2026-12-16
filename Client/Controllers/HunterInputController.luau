
const Players = game:GetService("Players")
const ReplicatedStorage = game:GetService("ReplicatedStorage")


const Hitbox = require(ReplicatedStorage.Client.Modules.Hitbox)
const CharacterUtil = require(ReplicatedStorage.Shared.Modules.Character.CharacterUtil)


const localPlayer = Players.LocalPlayer

const HunterContext = game.ReplicatedStorage.InputContexts.HunterContext
const FreezeAction = HunterContext.FreezeAction

const HunterEvents = ReplicatedStorage.Events.HunterEvents


local function handleHitResult(result: Hitbox.Results)
    if not result.Target then return end
    HunterEvents.Tag:FireServer(result.Target)
end

FreezeAction.Pressed:Connect(function()
    const character = CharacterUtil.Character(localPlayer.Character)
    if not character then return end

    const hitResult = Hitbox.Create({
        Character = character
    })

    handleHitResult(hitResult)
end)


return {}

