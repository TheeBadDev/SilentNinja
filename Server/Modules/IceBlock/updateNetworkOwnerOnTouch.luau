
const Players = game:GetService("Players")
const ReplicatedStorage = game:GetService("ReplicatedStorage")


const Throttle = require(ReplicatedStorage.Shared.Libraries.Throttle)
const CharacterUtil = require(ReplicatedStorage.Shared.Modules.Character.CharacterUtil)
const DestroyUtil = require(ReplicatedStorage.Shared.Utils.DestroyUtil)


const DEBOUNCE = 2


local function UpdateNetworkOwner(part: BasePart)
    
    local connection = part.Touched:Connect(function(hit)
        local character = CharacterUtil.IsAlive(hit.Parent)
        local player = character and Players:GetPlayerFromCharacter(character)
        
        if not player then return end

        local function changeNetworkOwner()
            part:SetNetworkOwner(player)
        end

        Throttle(`{character.Name}`,DEBOUNCE,changeNetworkOwner)
    end)

    DestroyUtil.Callback(part, function()
        connection:Disconnect()
        connection = nil
    end)
end


return {
    Fire = UpdateNetworkOwner,
}