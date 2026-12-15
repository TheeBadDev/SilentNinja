
const ReplicatedStorage = game:GetService("ReplicatedStorage")

const TagEnums = require(ReplicatedStorage.Shared.Enums.TagEnums)
const Observers = require(ReplicatedStorage.Shared.Libraries.Observers)

const HIDDEN_TRANSPARENCY = 1
const VISUAL_CLASSES = { "BasePart", "Decal" }
const EFFECT_CLASSES = { "ParticleEmitter", "Beam", "Trail", "Fire", "Smoke", "Sparkles" }




local function IsAnyClass(instance: Instance, classNames: { string }): boolean
    for _, className in classNames do
        if instance:IsA(className) then
            return true
        end
    end
    return false
end

local function IsVisual(instance: Instance): boolean
    return IsAnyClass(instance, VISUAL_CLASSES)
end

local function IsEffect(instance: Instance): boolean
    return IsAnyClass(instance, EFFECT_CLASSES)
end

local function ShouldHide(instance: Instance): boolean
    return IsVisual(instance) or IsEffect(instance)
end

local function HideVisual(visual: BasePart): () -> ()
    local originalTransparency = visual.Transparency
    visual.Transparency = HIDDEN_TRANSPARENCY

    const transparencyConnection = visual:GetPropertyChangedSignal("Transparency"):Connect(function()
        if visual.Transparency ~= HIDDEN_TRANSPARENCY then
            originalTransparency = visual.Transparency
            visual.Transparency = HIDDEN_TRANSPARENCY
        end
    end)

    return function()
        transparencyConnection:Disconnect()
        visual.Transparency = originalTransparency
    end
end

local function HideEffect(effect: ParticleEmitter): () -> ()
    const wasEnabled = effect.Enabled
    effect.Enabled = false
    if effect:IsA("ParticleEmitter") then
        effect:Clear()
    end

    return function()
        effect.Enabled = wasEnabled
    end
end

local function Hide(instance: Instance): (() -> ())?
    if IsVisual(instance) then
        return HideVisual(instance :: BasePart)
    end
    if IsEffect(instance) then
        return HideEffect(instance :: ParticleEmitter)
    end
    return nil
end

local function TagAdded(instance: Instance): () -> ()
    const restoreSelf = Hide(instance)
    const stopObservingDescendants = Observers.observeDescendants(instance, Hide, ShouldHide)

    return function()
        stopObservingDescendants()
        if restoreSelf then
            restoreSelf()
        end
    end
end


Observers.observeTag(TagEnums.INVISIBLE, TagAdded,{workspace})

return {}