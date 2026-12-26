--!strict

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConstants = require(Shared:WaitForChild("Constants"):WaitForChild("GameConstants") :: ModuleScript)
local GameConfig = require(Shared:WaitForChild("Config"):WaitForChild("GameConfig") :: ModuleScript)
local CharacterRegistry = require(Shared:WaitForChild("Characters"):WaitForChild("CharacterRegistry") :: ModuleScript)
local LanguageRegistry = require(Shared:WaitForChild("Languages"):WaitForChild("LanguageRegistry") :: ModuleScript)
local LetterPlaceholderBuilder =
	require(Shared:WaitForChild("Characters"):WaitForChild("Models"):WaitForChild("LetterPlaceholderBuilder") :: ModuleScript)

CharacterRegistry.assertValid()

local templates = Instance.new("Folder")
templates.Name = "CharacterTemplates"
templates.Parent = ServerStorage

for _, character in CharacterRegistry.getAll() do
	local model = LetterPlaceholderBuilder.build(character)
	model.Parent = templates
end

local learningPack = LanguageRegistry.getPack(GameConfig.defaultLanguages.learningLanguage)
local letterCount = if learningPack then #learningPack.letters else 0

print(
	string.format(
		"[%s] Server character foundation loaded (Phase %d). Learning language: %s. Characters: %d. Letters: %d.",
		GameConstants.GameName,
		GameConstants.Phase,
		GameConfig.defaultLanguages.learningLanguage,
		#CharacterRegistry.getAll(),
		letterCount
	)
)
