const HEADSHOT_SIZE = 150


return function(userId: number): string
	return `rbxthumb://type=AvatarHeadShot&id={userId}&w={HEADSHOT_SIZE}&h={HEADSHOT_SIZE}`
end
