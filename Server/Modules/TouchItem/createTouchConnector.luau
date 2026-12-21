const ReplicatedStorage = game:GetService("ReplicatedStorage")
const CharacterUtil = require(ReplicatedStorage.Shared.Modules.Character.CharacterUtil)



return function(hitbox: BasePart, callback: ()->())

    return hitbox.Touched:Connect(function(hit: BasePart)
        const character = CharacterUtil.IsAlive(hit.Parent)
        if not character then return end

        callback(character)
    end)
end