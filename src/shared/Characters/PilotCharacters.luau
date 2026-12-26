--!strict

local GameTypes = require(script.Parent.Parent.Types.GameTypes)
local UkA = require(script.Parent.Definitions.UkA)
local UkBe = require(script.Parent.Definitions.UkBe)

-- Ordered list of shipped character definitions. The registry is the lookup source of truth.
local PilotCharacters: { GameTypes.CharacterDefinition } = {
	UkA,
	UkBe,
}

return table.freeze(PilotCharacters)
