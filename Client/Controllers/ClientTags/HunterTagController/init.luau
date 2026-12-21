
const Players = game:GetService("Players")
const ReplicatedStorage = game:GetService("ReplicatedStorage")


const HoldAnimation = require(script.HoldAnimation)
const TagEnums = require(ReplicatedStorage.Shared.Enums.TagEnums)
const Observers = require(ReplicatedStorage.Shared.Libraries.Observers)


const localPlayer = Players.LocalPlayer


local function OnHunterTagAdded(character: Model)
    if localPlayer.Character ~= character then return end
    
    print("Play hold animation")
    HoldAnimation.Play()
    
    return function()
        print("STOP hold animation")
        HoldAnimation.Stop()
    end
end

Observers.observeTag(TagEnums.HUNTER, OnHunterTagAdded)


return {}