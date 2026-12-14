



return function (part: BasePart)
	if not part:IsA('BasePart') then return end
		
	part.CanTouch = false
	
	return function ()
		part.CanTouch = true
	end
	
end