const SUFFIXES = { "", "K", "M", "B", "T", "Qa", "Qi" }
const STEP = 1000
const DECIMAL_SCALE = 10


return function(amount: number): string
	local value = math.abs(amount)
	local suffixIndex = 1

	while value >= STEP and suffixIndex < #SUFFIXES do
		value /= STEP
		suffixIndex += 1
	end

	if suffixIndex == 1 then
		return tostring(math.floor(amount))
	end

	const sign = if amount < 0 then "-" else ""
	const rounded = math.floor(value * DECIMAL_SCALE) / DECIMAL_SCALE
	const number = if rounded == math.floor(rounded) then tostring(math.floor(rounded)) else tostring(rounded)
	return `{sign}{number}{SUFFIXES[suffixIndex]}`
end
