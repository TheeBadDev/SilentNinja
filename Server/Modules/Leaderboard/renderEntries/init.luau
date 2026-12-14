const clearRows = require(script.clearRows)
const createRow = require(script.createRow)


const ROW_NAME = "Entry"


type Entry = {
	UserId: number,
	Value: number,
}


return function(list: Instance, template: GuiObject, entries: { Entry })
	const rows: { GuiObject } = {}
	for rank, entry in entries do
		const row = createRow(template, rank, entry)
		row.Name = ROW_NAME
		table.insert(rows, row)
	end

	clearRows(list, ROW_NAME)

	for _, row in rows do
		row.Parent = list
	end
end
