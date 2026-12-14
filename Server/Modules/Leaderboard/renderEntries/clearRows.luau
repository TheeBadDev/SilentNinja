return function(list: Instance, rowName: string)
	for _, child in list:GetChildren() do
		if child.Name == rowName then
			child:Destroy()
		end
	end
end
