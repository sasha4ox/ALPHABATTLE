--!strict

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConstants = require(Shared:WaitForChild("Constants"):WaitForChild("GameConstants") :: ModuleScript)
local GameConfig = require(Shared:WaitForChild("Config"):WaitForChild("GameConfig") :: ModuleScript)

print(
	string.format(
		"[%s] Server foundation loaded (Phase %d). Learning language: %s.",
		GameConstants.GameName,
		GameConstants.Phase,
		GameConfig.defaultLanguages.learningLanguage
	)
)
