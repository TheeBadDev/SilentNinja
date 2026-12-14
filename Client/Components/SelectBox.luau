

const DEFAULT_LINE_THICKNESS = 0.08
const DEFAULT_COLOR = Color3.new(1, 1, 1)
const DEFAULT_SURFACE_TRANSPARENCY = 1
const DEFAULT_TRANSPARENCY = 0


export type Props = {
    Target: PVInstance,
    LineThickness: number?,
    Color3: Color3?,
    SurfaceColor3: Color3?,
    SurfaceTransparency: number?,
    Transparency: number?,
}


return function(props: Props): SelectionBox
    const box = Instance.new("SelectionBox")
    box.Adornee = props.Target
    box.LineThickness = props.LineThickness or DEFAULT_LINE_THICKNESS
    box.Color3 = props.Color3 or DEFAULT_COLOR
    box.SurfaceColor3 = props.SurfaceColor3 or props.Color3 or DEFAULT_COLOR
    box.SurfaceTransparency = props.SurfaceTransparency or DEFAULT_SURFACE_TRANSPARENCY
    box.Transparency = props.Transparency or DEFAULT_TRANSPARENCY
    box.Parent = props.Target

    return box
end