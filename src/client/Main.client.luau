--!strict

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConstants = require(Shared:WaitForChild("Constants"):WaitForChild("GameConstants") :: ModuleScript)
local GameConfig = require(Shared:WaitForChild("Config"):WaitForChild("GameConfig") :: ModuleScript)
local CharacterRegistry = require(Shared:WaitForChild("Characters"):WaitForChild("CharacterRegistry") :: ModuleScript)
local LanguageRegistry = require(Shared:WaitForChild("Languages"):WaitForChild("LanguageRegistry") :: ModuleScript)

CharacterRegistry.assertValid()

local uiPack = LanguageRegistry.getPack(GameConfig.defaultLanguages.uiLanguage)
local letterCount = if uiPack then #uiPack.letters else 0

print(
	string.format(
		"[%s] Client character foundation loaded (Phase %d). UI language: %s. Characters: %d. Letters: %d.",
		GameConstants.GameName,
		GameConstants.Phase,
		GameConfig.defaultLanguages.uiLanguage,
		#CharacterRegistry.getAll(),
		letterCount
	)
)
