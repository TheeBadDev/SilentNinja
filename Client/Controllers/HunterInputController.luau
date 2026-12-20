
const Players = game:GetService("Players")
const ReplicatedStorage = game:GetService("ReplicatedStorage")


const Hitbox = require(ReplicatedStorage.Client.Modules.Hitbox)
const CharacterUtil = require(ReplicatedStorage.Shared.Modules.Character.CharacterUtil)
const AnimationLoader = require(ReplicatedStorage.Shared.Modules.Loaders.AnimationLoader)
const SoundUtil = require(ReplicatedStorage.Shared.Utils.SoundUtil)


const localPlayer = Players.LocalPlayer

const HunterContext = game.ReplicatedStorage.InputContexts.HunterContext
const FreezeAction = HunterContext.FreezeAction

const HunterEvents = ReplicatedStorage.Events.HunterEvents
const slapAnimation = ReplicatedStorage.Assets.Animations.SlapWeapon.Slap
const swingSound = ReplicatedStorage.Assets.Sounds.SFX.Swoosh1


local function handleHitResult(result: Hitbox.Results)
    if not result.Target then return end
    HunterEvents.Tag:FireServer(result.Target)
end

local function playSlapAnimation(character: Model)
     const slapAnimationTrack = AnimationLoader.Load(character, slapAnimation.AnimationId) 

    slapAnimationTrack:Play()
end



FreezeAction.Pressed:Connect(function()
    const character = CharacterUtil.IsAlive(localPlayer.Character)
    if not character then return end
    
    playSlapAnimation(character)
    SoundUtil.PlayerCharacter(character, swingSound)
    
    const hitResult = Hitbox.Create({
        Character = character,
        ForwardOffset = 0.8,
    })

    handleHitResult(hitResult)
end)


return {}

