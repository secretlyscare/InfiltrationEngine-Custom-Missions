local function createModel(self: {Base: BasePart})
	local model = Instance.new("Model")
	local base = self.Base
	local Attribute = base:GetAttributes()
	local boundsPart = Instance.new("Part")
	boundsPart.Parent = model
	boundsPart.Anchored = true
	boundsPart.CastShadow = false
	boundsPart.Size = base.Size
	boundsPart:PivotTo(base:GetPivot())
	boundsPart.Transparency = 0
	boundsPart.Material = Enum.Material:FromName(Attribute.Material or "SmoothPlastic")
	boundsPart.Color = Attribute.Color or Color3.fromRGB(0, 0, 0)
	
	self.Model = model
	self.Parts = model:GetChildren()
end

return {
	InitModel = createModel,
	DefaultSize = Vector3.new(1, 10, 30),
}
