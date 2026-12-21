const ReplicatedStorage = game:GetService("ReplicatedStorage")


const PlayerCharacter = require(ReplicatedStorage.Client.Modules.PlayerCharacter)
const AnimationLoader = require(ReplicatedStorage.Shared.Modules.Loaders.AnimationLoader)


local holdAnimation = ReplicatedStorage.Assets.Animations.TouchItem.Hold
local animationTrack: AnimationTrack?


local function PlayHoldAnimation()
    if not animationTrack then 
        warn(`{holdAnimation} animation Track nil`)
        return 
    end

    animationTrack:Play()
end

local function StopHoldAnimation()
    if not animationTrack then return end
    animationTrack:Stop()
end


PlayerCharacter.OnAdded(function(character: Model)
    animationTrack = AnimationLoader.Load(character, holdAnimation.AnimationId)
    animationTrack.Priority = Enum.AnimationPriority.Action
end)


return {
    Stop = StopHoldAnimation,
    Play = PlayHoldAnimation,
}