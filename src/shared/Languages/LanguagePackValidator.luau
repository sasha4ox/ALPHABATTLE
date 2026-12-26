--!strict

local GameTypes = require(script.Parent.Parent.Types.GameTypes)
local Grapheme = require(script.Parent.Parent.Utilities.Grapheme)
local Validation = require(script.Parent.Parent.Utilities.Validation)

local LanguagePackValidator = {}

local LETTER_FIELDS = {
	"key",
	"languageId",
	"localizedName",
	"letterName",
	"sound",
	"forms",
	"exampleWords",
	"audio",
}

local function validateLetter(
	errors: { string },
	packId: string,
	ownerPrefix: string,
	letter: any,
	seenKeys: { [string]: boolean },
	seenUppercase: { [string]: boolean }
)
	local owner = ownerPrefix
	if type(letter) ~= "table" then
		Validation.add(errors, ownerPrefix .. " must be a table.")
		return
	end

	if Validation.isNonEmptyString(letter.key) then
		owner = ownerPrefix .. " '" .. letter.key .. "'"
	end

	for _, fieldName in LETTER_FIELDS do
		Validation.requireField(errors, owner, fieldName, letter[fieldName])
	end

	if letter.key ~= nil and not Validation.isNonEmptyString(letter.key) then
		Validation.add(errors, owner .. " has an empty key.")
	elseif Validation.isNonEmptyString(letter.key) then
		if seenKeys[letter.key] then
			Validation.add(errors, string.format("Language pack '%s' has duplicate letter key '%s'.", packId, letter.key))
		end
		seenKeys[letter.key] = true
	end

	if letter.languageId ~= nil and letter.languageId ~= packId then
		Validation.add(
			errors,
			string.format("%s has languageId '%s', which does not match pack '%s'.", owner, tostring(letter.languageId), packId)
		)
	end

	if letter.localizedName ~= nil and not Validation.isNonEmptyString(letter.localizedName) then
		Validation.add(errors, owner .. " has an empty localizedName.")
	end

	if letter.letterName ~= nil and not Validation.isNonEmptyString(letter.letterName) then
		Validation.add(errors, owner .. " has an empty letterName.")
	end

	if letter.sound ~= nil then
		if type(letter.sound) ~= "table" then
			Validation.add(errors, owner .. " sound must be a table.")
		else
			Validation.requireField(errors, owner .. " sound", "ipa", letter.sound.ipa)
			Validation.requireField(errors, owner .. " sound", "phonetic", letter.sound.phonetic)
			if letter.sound.ipa ~= nil and not Validation.isNonEmptyString(letter.sound.ipa) then
				Validation.add(errors, owner .. " sound.ipa must be a non-empty string.")
			end
			if letter.sound.phonetic ~= nil and not Validation.isNonEmptyString(letter.sound.phonetic) then
				Validation.add(errors, owner .. " sound.phonetic must be a non-empty string.")
			end
		end
	end

	if letter.forms ~= nil then
		if type(letter.forms) ~= "table" then
			Validation.add(errors, owner .. " forms must be a table.")
		else
			Validation.requireField(errors, owner .. " forms", "uppercase", letter.forms.uppercase)
			Validation.requireField(errors, owner .. " forms", "lowercase", letter.forms.lowercase)
			if letter.forms.uppercase ~= nil and not Grapheme.isValidGlyph(letter.forms.uppercase) then
				Validation.add(errors, owner .. " forms.uppercase must be a valid grapheme string.")
			end
			if letter.forms.lowercase ~= nil and not Grapheme.isValidGlyph(letter.forms.lowercase) then
				Validation.add(errors, owner .. " forms.lowercase must be a valid grapheme string.")
			end
			if Validation.isNonEmptyString(letter.forms.uppercase) then
				if seenUppercase[letter.forms.uppercase] then
					Validation.add(
						errors,
						string.format("Language pack '%s' has duplicate uppercase glyph '%s'.", packId, letter.forms.uppercase)
					)
				end
				seenUppercase[letter.forms.uppercase] = true
			end
		end
	end

	if letter.exampleWords ~= nil then
		if type(letter.exampleWords) ~= "table" or #letter.exampleWords == 0 then
			Validation.add(errors, owner .. " must include at least one example word.")
		else
			for index, exampleWord in letter.exampleWords do
				local exampleOwner = string.format("%s exampleWords[%d]", owner, index)
				if type(exampleWord) ~= "table" then
					Validation.add(errors, exampleOwner .. " must be a table.")
				else
					Validation.requireField(errors, exampleOwner, "word", exampleWord.word)
					Validation.requireField(errors, exampleOwner, "meaning", exampleWord.meaning)
					if exampleWord.word ~= nil and not Validation.isNonEmptyString(exampleWord.word) then
						Validation.add(errors, exampleOwner .. " word must be a non-empty string.")
					end
					if exampleWord.meaning ~= nil and not Validation.isNonEmptyString(exampleWord.meaning) then
						Validation.add(errors, exampleOwner .. " meaning must be a non-empty string.")
					end
				end
			end
		end
	end

	if letter.audio ~= nil then
		if type(letter.audio) ~= "table" then
			Validation.add(errors, owner .. " audio must be a table.")
		else
			Validation.requireField(errors, owner .. " audio", "letterName", letter.audio.letterName)
			Validation.requireField(errors, owner .. " audio", "letterSound", letter.audio.letterSound)
			Validation.requireField(errors, owner .. " audio", "exampleWords", letter.audio.exampleWords)
			if letter.audio.letterName ~= nil and not Validation.isNonEmptyString(letter.audio.letterName) then
				Validation.add(errors, owner .. " audio.letterName must be a non-empty asset reference.")
			end
			if letter.audio.letterSound ~= nil and not Validation.isNonEmptyString(letter.audio.letterSound) then
				Validation.add(errors, owner .. " audio.letterSound must be a non-empty asset reference.")
			end
			if letter.audio.letterName ~= nil and letter.audio.letterSound ~= nil and letter.audio.letterName == letter.audio.letterSound then
				Validation.add(errors, owner .. " must store letter-name and letter-sound audio separately.")
			end
			if type(letter.exampleWords) == "table" and type(letter.audio.exampleWords) == "table" then
				for _, exampleWord in letter.exampleWords do
					if type(exampleWord) == "table" and Validation.isNonEmptyString(exampleWord.word) then
						local audioRef = letter.audio.exampleWords[exampleWord.word]
						if not Validation.isNonEmptyString(audioRef) then
							Validation.add(
								errors,
								string.format("%s is missing an audio reference for example word '%s'.", owner, exampleWord.word)
							)
						end
					end
				end
			end
		end
	end
end

function LanguagePackValidator.validatePack(pack: any): GameTypes.ValidationResult
	local errors: { string } = {}

	if type(pack) ~= "table" then
		Validation.add(errors, "Language pack must be a table.")
		return Validation.result(errors)
	end

	local packId = if Validation.isNonEmptyString(pack.id) then pack.id else "<unknown>"
	local owner = "Language pack '" .. packId .. "'"

	Validation.requireField(errors, owner, "id", pack.id)
	Validation.requireField(errors, owner, "displayName", pack.displayName)
	Validation.requireField(errors, owner, "nativeName", pack.nativeName)
	Validation.requireField(errors, owner, "letters", pack.letters)
	Validation.requireField(errors, owner, "graphemeUnits", pack.graphemeUnits)

	if pack.id ~= nil and not Validation.isNonEmptyString(pack.id) then
		Validation.add(errors, "Language pack id must be a non-empty string.")
	end
	if pack.displayName ~= nil and not Validation.isNonEmptyString(pack.displayName) then
		Validation.add(errors, owner .. " displayName must be a non-empty string.")
	end
	if pack.nativeName ~= nil and not Validation.isNonEmptyString(pack.nativeName) then
		Validation.add(errors, owner .. " nativeName must be a non-empty string.")
	end

	local seenKeys: { [string]: boolean } = {}
	local seenUppercase: { [string]: boolean } = {}

	if pack.letters ~= nil then
		if type(pack.letters) ~= "table" then
			Validation.add(errors, owner .. " letters must be an array.")
		else
			for index, letter in pack.letters do
				validateLetter(errors, packId, string.format("%s letters[%d]", owner, index), letter, seenKeys, seenUppercase)
			end
		end
	end

	if pack.graphemeUnits ~= nil then
		if type(pack.graphemeUnits) ~= "table" then
			Validation.add(errors, owner .. " graphemeUnits must be an array.")
		else
			for index, unit in pack.graphemeUnits do
				validateLetter(
					errors,
					packId,
					string.format("%s graphemeUnits[%d]", owner, index),
					unit,
					seenKeys,
					seenUppercase
				)
				if type(unit) == "table" and type(unit.forms) == "table" and Validation.isNonEmptyString(unit.forms.uppercase) then
					if not Grapheme.isMultiCharacter(unit.forms.uppercase) then
						Validation.add(
							errors,
							string.format("%s grapheme unit '%s' must use a multi-character uppercase glyph.", owner, tostring(unit.key))
						)
					end
				end
			end
		end
	end

	return Validation.result(errors)
end

function LanguagePackValidator.validatePacks(packs: { any }): GameTypes.ValidationResult
	local errors: { string } = {}
	local seenIds: { [string]: boolean } = {}

	for index, pack in packs do
		local result = LanguagePackValidator.validatePack(pack)
		for _, message in result.errors do
			Validation.add(errors, message)
		end

		if type(pack) == "table" and Validation.isNonEmptyString(pack.id) then
			if seenIds[pack.id] then
				Validation.add(errors, string.format("Duplicate language pack id '%s'.", pack.id))
			end
			seenIds[pack.id] = true
		elseif type(pack) == "table" then
			Validation.add(errors, string.format("Language pack at index %d is missing a valid id.", index))
		end
	end

	return Validation.result(errors)
end

return table.freeze(LanguagePackValidator)
