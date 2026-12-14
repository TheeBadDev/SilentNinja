const TEMPLATE_NAME = "Template"
const REFRESH_LABEL_NAME = "ResetTimer"


export type BoardParts = {
	List: Instance,
	Template: GuiObject,
	RefreshLabel: TextLabel?,
}


local function findRefreshLabel(board: Instance): TextLabel?
	const label = board:FindFirstChild(REFRESH_LABEL_NAME, true)
	if label and label:IsA("TextLabel") then
		return label
	end
	return nil
end


return function(board: Instance): BoardParts
	const template = board:FindFirstChild(TEMPLATE_NAME, true)
	assert(template and template:IsA("GuiObject"), `[Leaderboard] No GuiObject named "{TEMPLATE_NAME}" found in {board:GetFullName()}`)

	return {
		List = template.Parent :: Instance,
		Template = template,
		RefreshLabel = findRefreshLabel(board),
	}
end
