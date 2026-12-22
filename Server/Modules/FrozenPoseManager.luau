
const ReplicatedStorage = game:GetService("ReplicatedStorage")
const AnimationLoader = require(ReplicatedStorage.Shared.Modules.Loaders.AnimationLoader)


const AnimationFolder = ReplicatedStorage.Assets.Animations.FrozenPoses
const DefaultAnimation = AnimationFolder.FrozenRun


local function PlayFrozenPose(character: Model)
    const animationTrack = AnimationLoader.Load(character, DefaultAnimation.AnimationId)
    animationTrack:Play()
end

local function StopFrozenPose(character: Model)
    const animationTrack = AnimationLoader.Load(character, DefaultAnimation.AnimationId)
    animationTrack:Stop()
end

return {
    Play = PlayFrozenPose,
    Stop = StopFrozenPose,
}