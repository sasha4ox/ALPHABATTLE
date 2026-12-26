--!strict

local GameTypes = require(script.Parent.Parent.Types.GameTypes)
local GameConstants = require(script.Parent.Parent.Constants.GameConstants)
local CharacterId = require(script.Parent.Parent.Utilities.CharacterId)
local Grapheme = require(script.Parent.Parent.Utilities.Grapheme)
local Validation = require(script.Parent.Parent.Utilities.Validation)

local CharacterValidator = {}

local REQUIRED_FIELDS = {
	"id",
	"languageId",
	"letterGlyph",
	"lowercaseGlyph",
	"characterName",
	"rarity",
	"combatClass",
	"health",
	"damage",
	"attackSpeed",
	"movementSpeed",
	"ability",
	"unlockRequirements",
	"model",
}

local ABILITY_FIELDS = { "id", "displayName", "kind", "weapon", "range" }
local UNLOCK_FIELDS = { "kind", "winsRequired" }
local MODEL_FIELDS = { "assetPath", "placeholderSilhouette" }

local combatClasses = Validation.setFromList(Validation.frozenValues(GameConstants.CombatClasses))
local rarities = Validation.setFromList(Validation.frozenValues(GameConstants.Rarities))
local abilityKinds = Validation.setFromList(Validation.frozenValues(GameConstants.AbilityKinds))
local weaponKinds = Validation.setFromList(Validation.frozenValues(GameConstants.WeaponKinds))
local unlockKinds = Validation.setFromList(Validation.frozenValues(GameConstants.UnlockKinds))
local silhouettes = Validation.setFromList(Validation.frozenValues(GameConstants.PlaceholderSilhouettes))

local function findLetterInPacks(packsById: { [string]: GameTypes.LanguagePack }, languageId: string, glyph: string): GameTypes.LetterDefinition?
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

function CharacterValidator.validateCharacter(
	character: any,
	packsById: { [string]: GameTypes.LanguagePack }
): GameTypes.ValidationResult
	local errors: { string } = {}

	if type(character) ~= "table" then
		Validation.add(errors, "Character definition must be a table.")
		return Validation.result(errors)
	end

	local owner = "Character"
	if Validation.isNonEmptyString(character.id) then
		owner = "Character '" .. character.id .. "'"
	end

	for _, fieldName in REQUIRED_FIELDS do
		Validation.requireField(errors, owner, fieldName, character[fieldName])
	end

	if character.id ~= nil then
		if not Validation.isNonEmptyString(character.id) or not CharacterId.isValid(character.id) then
			Validation.add(errors, owner .. " id must use the form '<language>:<key>'.")
		end
	end

	if character.languageId ~= nil and not Validation.isNonEmptyString(character.languageId) then
		Validation.add(errors, owner .. " languageId must be a non-empty string.")
	end

	if Validation.isNonEmptyString(character.id) and Validation.isNonEmptyString(character.languageId) then
		local idLanguage = CharacterId.languageOf(character.id)
		if idLanguage ~= character.languageId then
			Validation.add(
				errors,
				string.format(
					"%s languageId '%s' does not match the language in id '%s'.",
					owner,
					character.languageId,
					character.id
				)
			)
		end
	end

	if character.languageId ~= nil and packsById[character.languageId] == nil then
		Validation.add(errors, string.format("%s uses unknown languageId '%s'.", owner, tostring(character.languageId)))
	end

	if character.letterGlyph ~= nil and not Grapheme.isValidGlyph(character.letterGlyph) then
		Validation.add(errors, owner .. " letterGlyph must be a valid grapheme string.")
	end
	if character.lowercaseGlyph ~= nil and not Grapheme.isValidGlyph(character.lowercaseGlyph) then
		Validation.add(errors, owner .. " lowercaseGlyph must be a valid grapheme string.")
	end

	if
		Validation.isNonEmptyString(character.languageId)
		and Grapheme.isValidGlyph(character.letterGlyph)
		and packsById[character.languageId] ~= nil
	then
		local letter = findLetterInPacks(packsById, character.languageId, character.letterGlyph)
		if letter == nil then
			Validation.add(
				errors,
				string.format("%s letterGlyph '%s' is not in language pack '%s'.", owner, character.letterGlyph, character.languageId)
			)
		else
			if letter.languageId ~= character.languageId then
				Validation.add(errors, owner .. " letter languageId does not match the character languageId.")
			end
			if character.lowercaseGlyph ~= nil and letter.forms.lowercase ~= character.lowercaseGlyph then
				Validation.add(
					errors,
					string.format(
						"%s lowercaseGlyph '%s' does not match language pack form '%s'.",
						owner,
						tostring(character.lowercaseGlyph),
						letter.forms.lowercase
					)
				)
			end
			if letter.forms.uppercase ~= character.letterGlyph then
				Validation.add(
					errors,
					string.format(
						"%s letterGlyph '%s' does not match language pack uppercase form '%s'.",
						owner,
						character.letterGlyph,
						letter.forms.uppercase
					)
				)
			end
		end
	end

	if character.characterName ~= nil and not Validation.isNonEmptyString(character.characterName) then
		Validation.add(errors, owner .. " characterName must be a non-empty string.")
	end

	if character.rarity ~= nil and not rarities[character.rarity] then
		Validation.add(errors, string.format("%s has unknown rarity '%s'.", owner, tostring(character.rarity)))
	end

	if character.combatClass ~= nil and not combatClasses[character.combatClass] then
		Validation.add(errors, string.format("%s has unknown combat class '%s'.", owner, tostring(character.combatClass)))
	end

	if character.health ~= nil and not Validation.isPositiveNumber(character.health) then
		Validation.add(errors, owner .. " health must be a positive number.")
	end
	if character.damage ~= nil and not Validation.isPositiveNumber(character.damage) then
		Validation.add(errors, owner .. " damage must be a positive number.")
	end
	if character.attackSpeed ~= nil and not Validation.isPositiveNumber(character.attackSpeed) then
		Validation.add(errors, owner .. " attackSpeed must be a positive number.")
	end
	if character.movementSpeed ~= nil and not Validation.isPositiveNumber(character.movementSpeed) then
		Validation.add(errors, owner .. " movementSpeed must be a positive number.")
	end

	if character.ability ~= nil then
		if type(character.ability) ~= "table" then
			Validation.add(errors, owner .. " ability must be a table.")
		else
			for _, fieldName in ABILITY_FIELDS do
				Validation.requireField(errors, owner .. " ability", fieldName, character.ability[fieldName])
			end
			if character.ability.id ~= nil and not Validation.isNonEmptyString(character.ability.id) then
				Validation.add(errors, owner .. " ability.id must be a non-empty string.")
			end
			if character.ability.displayName ~= nil and not Validation.isNonEmptyString(character.ability.displayName) then
				Validation.add(errors, owner .. " ability.displayName must be a non-empty string.")
			end
			if character.ability.kind ~= nil and not abilityKinds[character.ability.kind] then
				Validation.add(errors, string.format("%s ability has unknown kind '%s'.", owner, tostring(character.ability.kind)))
			end
			if character.ability.weapon ~= nil and not weaponKinds[character.ability.weapon] then
				Validation.add(errors, string.format("%s ability has unknown weapon '%s'.", owner, tostring(character.ability.weapon)))
			end
			if character.ability.range ~= nil and not Validation.isPositiveNumber(character.ability.range) then
				Validation.add(errors, owner .. " ability.range must be a positive number.")
			end
		end
	end

	if character.unlockRequirements ~= nil then
		if type(character.unlockRequirements) ~= "table" then
			Validation.add(errors, owner .. " unlockRequirements must be a table.")
		else
			for _, fieldName in UNLOCK_FIELDS do
				Validation.requireField(errors, owner .. " unlockRequirements", fieldName, character.unlockRequirements[fieldName])
			end
			if character.unlockRequirements.kind ~= nil and not unlockKinds[character.unlockRequirements.kind] then
				Validation.add(
					errors,
					string.format("%s has unknown unlock kind '%s'.", owner, tostring(character.unlockRequirements.kind))
				)
			end
			if
				character.unlockRequirements.winsRequired ~= nil
				and not Validation.isNonNegativeNumber(character.unlockRequirements.winsRequired)
			then
				Validation.add(errors, owner .. " unlockRequirements.winsRequired must be a non-negative number.")
			end
		end
	end

	if character.model ~= nil then
		if type(character.model) ~= "table" then
			Validation.add(errors, owner .. " model must be a table.")
		else
			for _, fieldName in MODEL_FIELDS do
				Validation.requireField(errors, owner .. " model", fieldName, character.model[fieldName])
			end
			if character.model.assetPath ~= nil and not Validation.isNonEmptyString(character.model.assetPath) then
				Validation.add(errors, owner .. " model.assetPath must be a non-empty string.")
			end
			if character.model.placeholderSilhouette ~= nil and not silhouettes[character.model.placeholderSilhouette] then
				Validation.add(
					errors,
					string.format(
						"%s has unknown placeholder silhouette '%s'.",
						owner,
						tostring(character.model.placeholderSilhouette)
					)
				)
			end
		end
	end

	return Validation.result(errors)
end

function CharacterValidator.validateAll(characters: { any }, packs: { GameTypes.LanguagePack }): GameTypes.ValidationResult
	local errors: { string } = {}
	local packsById: { [string]: GameTypes.LanguagePack } = {}
	local seenIds: { [string]: boolean } = {}

	for _, pack in packs do
		if type(pack) == "table" and Validation.isNonEmptyString(pack.id) then
			packsById[pack.id] = pack
		end
	end

	if type(characters) ~= "table" then
		Validation.add(errors, "Character list must be an array.")
		return Validation.result(errors)
	end

	for index, character in characters do
		local result = CharacterValidator.validateCharacter(character, packsById)
		for _, message in result.errors do
			Validation.add(errors, message)
		end

		if type(character) == "table" and Validation.isNonEmptyString(character.id) then
			if seenIds[character.id] then
				Validation.add(errors, string.format("Duplicate character id '%s'.", character.id))
			end
			seenIds[character.id] = true
		elseif type(character) == "table" then
			Validation.add(errors, string.format("Character at index %d is missing a valid id.", index))
		end
	end

	return Validation.result(errors)
end

return table.freeze(CharacterValidator)
