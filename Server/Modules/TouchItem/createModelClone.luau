const ReplicatedStorage = game:GetService("ReplicatedStorage")



const TouchItemFolder = ReplicatedStorage.Assets.Models.TouchItems


return function(touchItemName: string): Model
    const modelReference = TouchItemFolder:FindFirstChild(touchItemName)
    assert(modelReference,`{touchItemName} not found in {TouchItemFolder} Folder`)
    
    return modelReference:Clone()
end