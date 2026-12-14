-- Must match the RTBF deletion template key pattern "User_{UserId}" so Roblox can erase this data automatically
const KEY_PREFIX = "User_"


local function encode(userId: number): string
	return `{KEY_PREFIX}{userId}`
end

local function decode(key: string): number?
	if key:sub(1, #KEY_PREFIX) ~= KEY_PREFIX then return nil end
	return tonumber(key:sub(#KEY_PREFIX + 1))
end


return {
	Encode = encode,
	Decode = decode,
}
