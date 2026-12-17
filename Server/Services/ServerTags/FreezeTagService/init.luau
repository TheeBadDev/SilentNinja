
const ReplicatedStorage = game:GetService("ReplicatedStorage")
const Players = game:GetService("Players")


const TagEnums = require(ReplicatedStorage.Shared.Enums.TagEnums)
const Observers = require(ReplicatedStorage.Shared.Libraries.Observers)

const IceBlock = require(script.IceBlock)



local function setPartsAnchored(character: Model, value: boolean)
     for _, part: BasePart in character:QueryDescendants(`BasePart`) do
        part.Anchored = value
    end
end

local function onTagAdded(character: Model)
    
    setPartsAnchored(character, true)
    const iceBlock = IceBlock(character)
    
    return function()
        iceBlock:Destroy()
        setPartsAnchored(character, false)

        -- Anchoring on the server takes physics ownership away from the client;
        -- without handing it back, movement input lags or is ignored.
        const player = Players:GetPlayerFromCharacter(character)
        const rootPart = character:FindFirstChild("HumanoidRootPart") :: BasePart?
        if player and rootPart and rootPart.Parent then
            rootPart:SetNetworkOwner(player)
        end
    end
end


Observers.observeTag(TagEnums.FROZEN_PLAYER, onTagAdded,{workspace})


return {}

