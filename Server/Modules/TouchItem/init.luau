


local ReplicatedStorage = game:GetService("ReplicatedStorage")


const TagEnums = require(ReplicatedStorage.Shared.Enums.TagEnums)
local _Maid = require(ReplicatedStorage.Shared.Libraries.Maid)

const createItemHitbox = require(script.createItemHitbox)
const createModelClone = require(script.createModelClone)
const createTouchConnector = require(script.createTouchConnector)
const equipTouchItem = require(script.equipTouchItem)


local TouchItem = {}
TouchItem.__index = TouchItem


type TouchItemData = {
    Maid: _Maid.Type,
}

export type Interface = setmetatable<TouchItemData, typeof(TouchItem)>

function TouchItem.new(character: Model, TouchItemName: string): Interface
    local self = setmetatable({
        Maid = _Maid.new(),
    }, TouchItem)
    
    self:Execute(character,TouchItemName)

    return self
end


function TouchItem.Execute(self: Interface, character: Model, touchItemName: string)
    const model = self:_createTouchItem(character, touchItemName)
    const hitbox = createItemHitbox(model)

    self.Maid['TouchConnection'] = createTouchConnector(hitbox,function(...)
        self:TouchedCharacter(...)
    end)
end

function TouchItem.TouchedCharacter(self: Interface, target: Model)
    target:AddTag(TagEnums.FROZEN_PLAYER)
end

function TouchItem._createTouchItem(self: Interface, character: Model, touchItemName: string): Model
    const model = createModelClone(touchItemName)
    equipTouchItem(character,model)
    
    self.Maid['Model'] = model

    return model
end


function TouchItem.Destroy(self: Interface)
    self.Maid:Destroy()
    for index, _ in pairs(self) do
        self[index] = nil
    end
end

return TouchItem