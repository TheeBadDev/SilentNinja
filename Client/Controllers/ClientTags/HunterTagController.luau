
const Players = game:GetService("Players")
const ReplicatedStorage = game:GetService("ReplicatedStorage")
const StarterPlayer = game:GetService("StarterPlayer")


const ChangeDefaultAnimation = require(ReplicatedStorage.Client.Modules.ChangeDefaultAnimation)
const TagEnums = require(ReplicatedStorage.Shared.Enums.TagEnums)
const Observers = require(ReplicatedStorage.Shared.Libraries.Observers)
const CharacterUtil = require(ReplicatedStorage.Shared.Modules.Character.CharacterUtil)
const AnimationLoader = require(ReplicatedStorage.Shared.Modules.Loaders.AnimationLoader)


const localPlayer = Players.LocalPlayer
const HunterContext = game.ReplicatedStorage.InputContexts.HunterContext
const holdAnimation = ReplicatedStorage.Assets.Animations.SlapWeapon.Hold
const HunterConfig = ReplicatedStorage.Settings.Hunter


local function OnHunterTagAdded(character: Model)
    if localPlayer.Character ~= character then return end

    const humanoid = CharacterUtil.Humanoid(character)
    const holdTrack = AnimationLoader.Load(character, holdAnimation.AnimationId) :: AnimationTrack

    holdTrack.Priority = Enum.AnimationPriority.Action
    holdTrack:Play()

    humanoid.WalkSpeed *= HunterConfig.WalkSpeed.Multiplier.Value
    
    HunterContext.Enabled = true
    
    return function()
        HunterContext.Enabled = false
        
        if not CharacterUtil.IsAlive(localPlayer.Character) then return end

        holdTrack:Stop()
        ChangeDefaultAnimation.Reset("idle")
        humanoid.WalkSpeed = StarterPlayer.CharacterWalkSpeed
    end
end

Observers.observeTag(TagEnums.HUNTER, OnHunterTagAdded)


return {}