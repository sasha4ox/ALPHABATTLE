--!strict

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConstants = require(Shared:WaitForChild("Constants"):WaitForChild("GameConstants") :: ModuleScript)
local GameConfig = require(Shared:WaitForChild("Config"):WaitForChild("GameConfig") :: ModuleScript)

print(
	string.format(
		"[%s] Client foundation loaded (Phase %d). UI language: %s.",
		GameConstants.GameName,
		GameConstants.Phase,
		GameConfig.defaultLanguages.uiLanguage
	)
)
