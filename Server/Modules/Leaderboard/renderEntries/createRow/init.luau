const getUsername = require(script.getUsername)
const getHeadshot = require(script.getHeadshot)
const formatAmount = require(script.formatAmount)


const RANK_LABEL_NAME = "Rank"
const USERNAME_LABEL_NAME = "Username"
const AMOUNT_LABEL_NAME = "Amount"
const IMAGE_NAME = "Image"


type Entry = {
	UserId: number,
	Value: number,
}


local function setText(row: GuiObject, labelName: string, text: string)
	const label = row:FindFirstChild(labelName)
	if label and label:IsA("TextLabel") then
		label.Text = text
	end
end

local function setImage(row: GuiObject, imageName: string, image: string)
	const imageLabel = row:FindFirstChild(imageName)
	if imageLabel and imageLabel:IsA("ImageLabel") then
		imageLabel.Image = image
	end
end


return function(template: GuiObject, rank: number, entry: Entry): GuiObject
	const row = template:Clone()
	row.Visible = true
	row.LayoutOrder = rank

	setText(row, RANK_LABEL_NAME, tostring(rank))
	setText(row, USERNAME_LABEL_NAME, getUsername(entry.UserId))
	setText(row, AMOUNT_LABEL_NAME, formatAmount(entry.Value))
	setImage(row, IMAGE_NAME, getHeadshot(entry.UserId))

	return row
end
