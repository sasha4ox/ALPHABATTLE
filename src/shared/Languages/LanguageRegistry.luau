--!strict

local GameTypes = require(script.Parent.Parent.Types.GameTypes)
local Ukrainian = require(script.Parent.Ukrainian)
local English = require(script.Parent.English)
local LanguagePackValidator = require(script.Parent.LanguagePackValidator)

local packsById: { [GameTypes.LanguageId]: GameTypes.LanguagePack } = {
	[Ukrainian.id] = Ukrainian,
	[English.id] = English,
}

local orderedPacks = { Ukrainian, English }

local LanguageRegistry = {}

function LanguageRegistry.getPacks(): { GameTypes.LanguagePack }
	return orderedPacks
end

function LanguageRegistry.getPack(languageId: GameTypes.LanguageId): GameTypes.LanguagePack?
	return packsById[languageId]
end

function LanguageRegistry.getLetterByGlyph(languageId: GameTypes.LanguageId, glyph: GameTypes.Grapheme): GameTypes.LetterDefinition?
	local pack = packsById[languageId]
	if pack == nil then
		return nil
	end

	for _, letter in pack.letters do
		if letter.forms.uppercase == glyph or letter.forms.lowercase == glyph then
			return letter
		end
	end

	for _, unit in pack.graphemeUnits do
		if unit.forms.uppercase == glyph or unit.forms.lowercase == glyph then
			return unit
		end
	end

	return nil
end

function LanguageRegistry.validate(): GameTypes.ValidationResult
	return LanguagePackValidator.validatePacks(orderedPacks)
end

function LanguageRegistry.assertValid()
	local result = LanguageRegistry.validate()
	if not result.ok then
		error("Language registry validation failed:\n- " .. table.concat(result.errors, "\n- "))
	end
end

return table.freeze(LanguageRegistry)
