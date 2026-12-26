--!strict

local GameTypes = require(script.Parent.Parent.Types.GameTypes)

-- English pack scaffolding only. The shared schema is present, and the alphabet is left empty
-- until a later phase adds English letters as data.
local English: GameTypes.LanguagePack = {
	id = "en",
	displayName = "English",
	nativeName = "English",
	letters = {},
	graphemeUnits = {},
}

return table.freeze(English)
