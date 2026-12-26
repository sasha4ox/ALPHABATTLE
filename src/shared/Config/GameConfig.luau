--!strict

local GameTypes = require(script.Parent.Parent.Types.GameTypes)
local GameConstants = require(script.Parent.Parent.Constants.GameConstants)

-- UI language and learning language stay independent. Both default to Ukrainian.
local defaultLanguages: GameTypes.LanguageSettings = table.freeze({
	uiLanguage = GameConstants.Languages.Ukrainian,
	learningLanguage = GameConstants.Languages.Ukrainian,
})

local GameConfig = {
	defaultLanguages = defaultLanguages,
}

return table.freeze(GameConfig)
