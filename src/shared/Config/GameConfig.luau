--!strict

local GameTypes = require(script.Parent.Parent.Types.GameTypes)
local GameConstants = require(script.Parent.Parent.Constants.GameConstants)

-- Default selections only. Language packs and localized UI are added in later phases.
local defaultLanguages: GameTypes.LanguageSettings = table.freeze({
	uiLanguage = GameConstants.Languages.Ukrainian,
	learningLanguage = GameConstants.Languages.Ukrainian,
})

local GameConfig = {
	defaultLanguages = defaultLanguages,
}

return table.freeze(GameConfig)
