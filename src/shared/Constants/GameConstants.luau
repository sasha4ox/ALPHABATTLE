--!strict

local GameTypes = require(script.Parent.Parent.Types.GameTypes)

local ukrainian: GameTypes.LanguageId = "uk"
local english: GameTypes.LanguageId = "en"
local player: GameTypes.TeamSide = "Player"
local ai: GameTypes.TeamSide = "AI"

local GameConstants = {
	GameName = "ALPHABATTLE",
	Phase = 1,
	Languages = table.freeze({
		Ukrainian = ukrainian,
		English = english,
	}),
	CharacterIdSeparator = ":",
	Teams = table.freeze({
		Player = player,
		AI = ai,
	}),
}

return table.freeze(GameConstants)
