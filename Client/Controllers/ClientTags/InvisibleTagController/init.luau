const ReplicatedStorage = game:GetService("ReplicatedStorage")

const TagEnums = require(ReplicatedStorage.Shared.Enums.TagEnums)
const Observers = require(ReplicatedStorage.Shared.Libraries.Observers)
const TransparencyHider = require(script.TransparencyHider)
const EmitterHider = require(script.EmitterHider)

local function ShouldHide(instance: Instance): boolean
    return TransparencyHider.IsVisual(instance) or EmitterHider.IsEffect(instance)
end

local function Hide(instance: Instance): (() -> ())?
    if TransparencyHider.IsVisual(instance) then
        return TransparencyHider.Hide(instance :: BasePart)
    end
    if EmitterHider.IsEffect(instance) then
        return EmitterHider.Hide(instance :: ParticleEmitter)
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