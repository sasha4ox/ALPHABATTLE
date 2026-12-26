--!strict

local GameTypes = require(script.Parent.Parent.Parent.Types.GameTypes)
local GameConstants = require(script.Parent.Parent.Parent.Constants.GameConstants)

-- Builds letter-shaped placeholder models. Visible parts follow the А and Б silhouettes.
-- Details such as faces, arms, swords, and shields stay small so the letter remains readable.

local LetterPlaceholderBuilder = {}

local function createPart(name: string, size: Vector3, color: Color3, cframe: CFrame): Part
	local part = Instance.new("Part")
	part.Name = name
	part.Size = size
	part.Color = color
	part.CFrame = cframe
	part.Anchored = true
	part.CanCollide = false
	part.Material = Enum.Material.SmoothPlastic
	part.TopSurface = Enum.SurfaceType.Smooth
	part.BottomSurface = Enum.SurfaceType.Smooth
	part.CastShadow = true
	return part
end

local function weldTo(root: BasePart, part: BasePart)
	local weld = Instance.new("WeldConstraint")
	weld.Part0 = root
	weld.Part1 = part
	weld.Parent = part
end

local function addFace(model: Model, root: BasePart, origin: CFrame, color: Color3)
	local leftEye = createPart("LeftEye", Vector3.new(0.28, 0.28, 0.18), Color3.fromRGB(30, 30, 30), origin * CFrame.new(-0.28, 0.12, -0.7))
	local rightEye = createPart("RightEye", Vector3.new(0.28, 0.28, 0.18), Color3.fromRGB(30, 30, 30), origin * CFrame.new(0.28, 0.12, -0.7))
	local mouth = createPart("Mouth", Vector3.new(0.5, 0.12, 0.16), color, origin * CFrame.new(0, -0.22, -0.7))
	leftEye.Parent = model
	rightEye.Parent = model
	mouth.Parent = model
	weldTo(root, leftEye)
	weldTo(root, rightEye)
	weldTo(root, mouth)
end

local function createRoot(model: Model, character: GameTypes.CharacterDefinition): Part
	local root = createPart("Root", Vector3.new(1, 1, 1), Color3.fromRGB(255, 255, 255), CFrame.new())
	root.Transparency = 1
	root.CanCollide = false
	root.Parent = model
	model.PrimaryPart = root
	model:SetAttribute("CharacterId", character.id)
	model:SetAttribute("LetterGlyph", character.letterGlyph)
	model:SetAttribute("PlaceholderSilhouette", character.model.placeholderSilhouette)
	return root
end

local function buildLetterA(character: GameTypes.CharacterDefinition): Model
	local model = Instance.new("Model")
	model.Name = character.id

	local bodyColor = Color3.fromRGB(232, 93, 74)
	local accentColor = Color3.fromRGB(255, 196, 84)
	local root = createRoot(model, character)

	local leftLeg = createPart("LeftStroke", Vector3.new(1.15, 8.2, 1.15), bodyColor, CFrame.new(-1.55, 4.1, 0) * CFrame.Angles(0, 0, math.rad(16)))
	local rightLeg = createPart("RightStroke", Vector3.new(1.15, 8.2, 1.15), bodyColor, CFrame.new(1.55, 4.1, 0) * CFrame.Angles(0, 0, math.rad(-16)))
	local crossbar = createPart("Crossbar", Vector3.new(3.5, 0.95, 1.15), bodyColor, CFrame.new(0, 3.15, 0))
	local leftArm = createPart("LeftArm", Vector3.new(0.45, 1.5, 0.45), accentColor, CFrame.new(-2.35, 3.15, 0) * CFrame.Angles(0, 0, math.rad(18)))
	local rightArm = createPart("RightArm", Vector3.new(0.45, 1.5, 0.45), accentColor, CFrame.new(2.35, 3.15, 0) * CFrame.Angles(0, 0, math.rad(-18)))
	local sword = createPart("Sword", Vector3.new(0.28, 3.1, 0.28), Color3.fromRGB(220, 226, 235), CFrame.new(2.85, 4.3, 0))
	local hilt = createPart("SwordHilt", Vector3.new(0.9, 0.22, 0.22), Color3.fromRGB(120, 78, 42), CFrame.new(2.85, 2.75, 0))

	for _, part in { leftLeg, rightLeg, crossbar, leftArm, rightArm, sword, hilt } do
		part.Parent = model
		weldTo(root, part)
	end

	addFace(model, root, CFrame.new(0, 7.55, 0), Color3.fromRGB(120, 40, 40))
	return model
end

local function buildLetterBe(character: GameTypes.CharacterDefinition): Model
	local model = Instance.new("Model")
	model.Name = character.id

	local bodyColor = Color3.fromRGB(62, 122, 196)
	local accentColor = Color3.fromRGB(168, 196, 230)
	local root = createRoot(model, character)

	local stem = createPart("Stem", Vector3.new(1.7, 8.2, 1.7), bodyColor, CFrame.new(-1.7, 4.1, 0))
	local topBar = createPart("TopBar", Vector3.new(4.4, 1.55, 1.7), bodyColor, CFrame.new(0.35, 7.4, 0))
	local midBar = createPart("MidBar", Vector3.new(3.7, 1.25, 1.7), bodyColor, CFrame.new(0.15, 4.15, 0))
	local bottomBar = createPart("BottomBar", Vector3.new(4.4, 1.55, 1.7), bodyColor, CFrame.new(0.35, 0.8, 0))
	local bowl = createPart("Bowl", Vector3.new(1.55, 3.15, 1.7), bodyColor, CFrame.new(2.15, 2.45, 0))
	local leftArm = createPart("LeftArm", Vector3.new(0.55, 1.7, 0.55), accentColor, CFrame.new(-2.85, 4.3, 0))
	local rightArm = createPart("RightArm", Vector3.new(0.55, 1.7, 0.55), accentColor, CFrame.new(3.15, 2.5, 0))
	local shield = createPart("Shield", Vector3.new(0.35, 3.4, 2.6), Color3.fromRGB(214, 224, 236), CFrame.new(-3.35, 4.1, 0))
	local shieldBoss = createPart("ShieldBoss", Vector3.new(0.28, 0.8, 0.8), Color3.fromRGB(232, 196, 84), CFrame.new(-3.55, 4.1, 0))

	for _, part in { stem, topBar, midBar, bottomBar, bowl, leftArm, rightArm, shield, shieldBoss } do
		part.Parent = model
		weldTo(root, part)
	end

	addFace(model, root, CFrame.new(-1.7, 6.15, 0), Color3.fromRGB(30, 55, 95))
	return model
end

function LetterPlaceholderBuilder.build(character: GameTypes.CharacterDefinition): Model
	local silhouette = character.model.placeholderSilhouette
	if silhouette == GameConstants.PlaceholderSilhouettes.LetterA then
		return buildLetterA(character)
	elseif silhouette == GameConstants.PlaceholderSilhouettes.LetterBe then
		return buildLetterBe(character)
	end

	error(string.format("No letter placeholder builder for silhouette '%s'.", tostring(silhouette)))
end

function LetterPlaceholderBuilder.hasSilhouette(silhouette: string): boolean
	return silhouette == GameConstants.PlaceholderSilhouettes.LetterA
		or silhouette == GameConstants.PlaceholderSilhouettes.LetterBe
end

return table.freeze(LetterPlaceholderBuilder)
