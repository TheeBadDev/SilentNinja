
const Players = game:GetService("Players")
const ReplicatedStorage = game:GetService("ReplicatedStorage")


const ChangeDefaultAnimation = require(ReplicatedStorage.Client.Modules.ChangeDefaultAnimation)
const TagEnums = require(ReplicatedStorage.Shared.Enums.TagEnums)
const Observers = require(ReplicatedStorage.Shared.Libraries.Observers)
const AnimationLoader = require(ReplicatedStorage.Shared.Modules.Loaders.AnimationLoader)


const localPlayer = Players.LocalPlayer
const HunterContext = game.ReplicatedStorage.InputContexts.HunterContext
const holdAnimation = ReplicatedStorage.Assets.Animations.SlapWeapon.Hold


local function OnHunterTagAdded(character: Model)
    if localPlayer.Character ~= character then return end

    const holdTrack = AnimationLoader.Load(character, holdAnimation.AnimationId) :: AnimationTrack

    holdTrack.Priority = Enum.AnimationPriority.Action
    holdTrack:Play()


    HunterContext.Enabled = true
    
    return function()
        HunterContext.Enabled = false
        ChangeDefaultAnimation.Reset("idle")
        holdTrack:Stop()
    end
end

Observers.observeTag(TagEnums.HUNTER, OnHunterTagAdded)


return {}