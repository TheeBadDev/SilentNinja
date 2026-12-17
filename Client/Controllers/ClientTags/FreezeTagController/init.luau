
const ReplicatedStorage = game:GetService("ReplicatedStorage")


const TagEnums = require(ReplicatedStorage.Shared.Enums.TagEnums)
const Observers = require(ReplicatedStorage.Shared.Libraries.Observers)

const breakIcePrompt = require(script.breakIcePrompt)


const RunnerEvents = game.ReplicatedStorage.Events.RunnerEvents


local function OnPromptTriggered(frozenCharacter: Model)
    RunnerEvents.Unfreeze:FireServer(frozenCharacter)
end

local function onTagAdded(character: Model)
    const prompt = breakIcePrompt(character)

    local connection = prompt.Triggered:Connect(function()
        OnPromptTriggered(character)
    end)

    return function()
        prompt:Destroy()
        connection:Disconnect()
        connection = nil
    end
end

Observers.observeTag(TagEnums.FROZEN_PLAYER, onTagAdded,{workspace})


return {}