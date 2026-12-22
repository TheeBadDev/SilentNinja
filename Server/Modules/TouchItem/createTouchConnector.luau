
const ReplicatedStorage = game:GetService("ReplicatedStorage")


const TagEnums = require(ReplicatedStorage.Shared.Enums.TagEnums)
const Throttle = require(ReplicatedStorage.Shared.Libraries.Throttle)
const CharacterUtil = require(ReplicatedStorage.Shared.Modules.Character.CharacterUtil)


const DEBOUNCE = 1


return function(hitbox: BasePart, callback: ()->())

    local function fireCallback(_,target: Model)
        if target:HasTag(TagEnums.HUNTER) then return end
        if target:HasTag(TagEnums.FROZEN_PLAYER) then return end

        callback(target)
    end

    return hitbox.Touched:Connect(function(hit: BasePart)
        
        const character = CharacterUtil.IsAlive(hit.Parent) :: Model
        if not character then return end

        Throttle(`{character.Name}TouchedItem`,DEBOUNCE,fireCallback,character)

    end)
end