--!strict

local GameTypes = require(script.Parent.Parent.Types.GameTypes)
local LanguageRegistry = require(script.Parent.Parent.Languages.LanguageRegistry)
local LanguagePackValidator = require(script.Parent.Parent.Languages.LanguagePackValidator)
local PilotCharacters = require(script.Parent.PilotCharacters)
local CharacterValidator = require(script.Parent.CharacterValidator)

-- Single source of truth for character definitions.
local charactersById: { [GameTypes.CharacterId]: GameTypes.CharacterDefinition } = {}
for _, character in PilotCharacters do
	charactersById[character.id] = character
end

local CharacterRegistry = {}

function CharacterRegistry.getAll(): { GameTypes.CharacterDefinition }
	return PilotCharacters
end

function CharacterRegistry.get(characterId: GameTypes.CharacterId): GameTypes.CharacterDefinition?
	return charactersById[characterId]
end

function CharacterRegistry.getByLanguage(languageId: GameTypes.LanguageId): { GameTypes.CharacterDefinition }
	local matches = {}
	for _, character in PilotCharacters do
		if character.languageId == languageId then
			table.insert(matches, character)
		end
	end
	return matches
end

function CharacterRegistry.validate(): GameTypes.ValidationResult
	local languageResult = LanguagePackValidator.validatePacks(LanguageRegistry.getPacks())
	local characterResult = CharacterValidator.validateAll(PilotCharacters, LanguageRegistry.getPacks())
	local errors: { string } = {}

	for _, message in languageResult.errors do
		table.insert(errors, message)
	end
	for _, message in characterResult.errors do
		table.insert(errors, message)
	end

	return table.freeze({
		ok = #errors == 0,
		errors = table.freeze(errors),
	})
end

function CharacterRegistry.assertValid()
	local result = CharacterRegistry.validate()
	if not result.ok then
		error("Character registry validation failed:\n- " .. table.concat(result.errors, "\n- "))
	end
end

return table.freeze(CharacterRegistry)
