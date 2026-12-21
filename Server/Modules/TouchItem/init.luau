


local ReplicatedStorage = game:GetService("ReplicatedStorage")


const equipTouchItem = require(script.equipTouchItem)
local _Maid = require(ReplicatedStorage.Shared.Libraries.Maid)


const TouchItemFolder = ReplicatedStorage.Assets.Models.TouchItems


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


function TouchItem.Execute(self: Interface, character: Model, TouchItemName: string)
    const model = TouchItemFolder:FindFirstChild(TouchItemName)
    assert(model,`{TouchItemName} not found in {TouchItemFolder} Folder`)

    equipTouchItem(character,model)
end


function TouchItem.Destroy(self: Interface)
    self.Maid:Destroy()
    for index, _ in pairs(self) do
        self[index] = nil
    end
end

return TouchItem