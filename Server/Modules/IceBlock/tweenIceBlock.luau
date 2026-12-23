

local TweenService = game:GetService("TweenService")

const ICE_PADDING = Vector3.new(1, 1, 4)
const GROW_EASING = Enum.EasingStyle.Back


return function(iceBlock: BasePart, duration: number, target: Model): Tween
	local _, targetSize = target:GetBoundingBox()
	local blockSize = targetSize + ICE_PADDING

	local growTween = TweenService:Create(
		iceBlock,
		TweenInfo.new(duration, GROW_EASING, Enum.EasingDirection.Out),
		{ Size = blockSize }
	)
	growTween:Play()

	return growTween
end