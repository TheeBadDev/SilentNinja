

const promptTemplate = Instance.new('ProximityPrompt')
promptTemplate.RequiresLineOfSight = false
promptTemplate.Name = 'Break'
promptTemplate.RequiresLineOfSight = false
promptTemplate.HoldDuration = 0.2
promptTemplate.ActionText = "HOLD"
promptTemplate.ObjectText = 'Break Ice'

return function(instance: Instance): ProximityPrompt
    const prompt = promptTemplate:Clone()
    prompt.Parent = instance
    return prompt
end
