--!strict

-- Standalone checks for Phase 2 character and language data.
-- The Python harness copies rewritten shared modules next to this file.

local CharacterRegistry = require("./shared/Characters/CharacterRegistry")
local CharacterValidator = require("./shared/Characters/CharacterValidator")
local LanguageRegistry = require("./shared/Languages/LanguageRegistry")
local LanguagePackValidator = require("./shared/Languages/LanguagePackValidator")
local PilotCharacters = require("./shared/Characters/PilotCharacters")
local Grapheme = require("./shared/Utilities/Grapheme")
local CharacterId = require("./shared/Utilities/CharacterId")

local failures = 0

local function fail(message: string)
	failures += 1
	print("FAIL: " .. message)
end

local function pass(message: string)
	print("PASS: " .. message)
end

local function expect(condition: boolean, message: string)
	if condition then
		pass(message)
	else
		fail(message)
	end
end

local function containsError(errors: { string }, needle: string): boolean
	for _, message in errors do
		if string.find(message, needle, 1, true) ~= nil then
			return true
		end
	end
	return false
end

local function cloneCharacter(character: any): any
	local copy = {}
	for key, value in character do
		if type(value) == "table" then
			local nested = {}
			for nestedKey, nestedValue in value do
				nested[nestedKey] = nestedValue
			end
			copy[key] = nested
		else
			copy[key] = value
		end
	end
	return copy
end

local liveResult = CharacterRegistry.validate()
expect(liveResult.ok, "shipped character and language data validate")
if not liveResult.ok then
	for _, message in liveResult.errors do
		print("  " .. message)
	end
end

local ukA = CharacterRegistry.get("uk:A")
local ukBe = CharacterRegistry.get("uk:Б")
expect(ukA ~= nil, "registry contains uk:A")
expect(ukBe ~= nil, "registry contains uk:Б")
expect(#CharacterRegistry.getAll() == 2, "only the two pilot characters are registered")

if ukA then
	expect(ukA.letterGlyph == "А", "uk:A uses letter glyph А")
	expect(ukA.lowercaseGlyph == "а", "uk:A stores lowercase а")
	expect(ukA.combatClass == "Attacker", "uk:A is an Attacker")
	expect(ukA.ability.weapon == "Sword", "uk:A uses a sword")
	expect(ukA.movementSpeed > ukBe.movementSpeed, "uk:A moves faster than uk:Б")
	expect(ukA.health < ukBe.health, "uk:A has less health than uk:Б")
	expect(ukA.model.placeholderSilhouette == "letter-A", "uk:A references the А silhouette")
end

if ukBe then
	expect(ukBe.letterGlyph == "Б", "uk:Б uses letter glyph Б")
	expect(ukBe.lowercaseGlyph == "б", "uk:Б stores lowercase б")
	expect(ukBe.combatClass == "Tank", "uk:Б is a Tank")
	expect(ukBe.ability.weapon == "Shield", "uk:Б uses a shield")
	expect(ukBe.model.placeholderSilhouette == "letter-Be", "uk:Б references the Б silhouette")
end

expect(CharacterId.parse("uk:A") == "uk", "character ids are namespaced")
expect(CharacterId.parse("en:A") == "en", "en:A is a valid namespaced id shape")
expect(CharacterId.parse("1") == nil, "alphabet position is not a valid character id")

local ukrainian = LanguageRegistry.getPack("uk")
local english = LanguageRegistry.getPack("en")
expect(ukrainian ~= nil, "Ukrainian language pack is registered")
expect(english ~= nil, "English language pack scaffolding is registered")

if ukrainian then
	expect(#ukrainian.letters == 33, "Ukrainian pack contains 33 letters")
	local letterA = LanguageRegistry.getLetterByGlyph("uk", "А")
	local letterBe = LanguageRegistry.getLetterByGlyph("uk", "Б")
	expect(letterA ~= nil and letterA.letterName == "а", "Ukrainian А stores letter name а")
	expect(letterA ~= nil and letterA.sound.ipa == "ɑ", "Ukrainian А stores phonetic sound separately")
	expect(letterA ~= nil and letterA.letterName ~= letterA.sound.ipa, "letter name and IPA sound are separate fields")
	expect(letterA ~= nil and letterA.forms.lowercase == "а", "Ukrainian А stores lowercase form")
	expect(letterA ~= nil and #letterA.exampleWords >= 1, "Ukrainian А has example words")
	expect(letterA ~= nil and letterA.audio.letterName ~= letterA.audio.letterSound, "letter name and sound audio refs are separate")
	expect(letterBe ~= nil and letterBe.letterName == "бе", "Ukrainian Б stores letter name бе")
	expect(letterBe ~= nil and letterBe.sound.phonetic == "бе", "Ukrainian Б stores phonetic sound")
	expect(#ukrainian.graphemeUnits >= 1, "Ukrainian pack includes multi-character grapheme units")
	local dzh = LanguageRegistry.getLetterByGlyph("uk", "ДЖ")
	expect(dzh ~= nil and dzh.forms.uppercase == "ДЖ", "multi-character grapheme ДЖ is stored in the pack")
	expect(Grapheme.isMultiCharacter("ДЖ"), "ДЖ is recognized as a multi-character grapheme")
end

if english then
	expect(#english.letters == 0, "English scaffolding does not invent a full alphabet")
	expect(LanguagePackValidator.validatePack(english).ok, "English scaffolding matches the shared schema")
end

local combining = "A\u{0301}"
expect(Grapheme.count(combining) == 1, "a combining accent stays in one grapheme cluster")
expect(Grapheme.count("ДЖ") == 2, "ДЖ contains two grapheme clusters inside one glyph string")

local packs = LanguageRegistry.getPacks()

if ukA then
	local missingHealth = cloneCharacter(ukA)
	missingHealth.health = nil
	local missingResult = CharacterValidator.validateAll({ missingHealth }, packs)
	expect(not missingResult.ok and containsError(missingResult.errors, "missing required field 'health'"), "missing fields are rejected")

	local duplicateResult = CharacterValidator.validateAll({ ukA, ukA }, packs)
	expect(not duplicateResult.ok and containsError(duplicateResult.errors, "Duplicate character id"), "duplicate ids are rejected")

	local mismatched = cloneCharacter(ukA)
	mismatched.languageId = "en"
	local mismatchResult = CharacterValidator.validateAll({ mismatched }, packs)
	expect(not mismatchResult.ok and containsError(mismatchResult.errors, "does not match the language in id"), "mismatched language ids are rejected")

	local unknownClass = cloneCharacter(ukA)
	unknownClass.combatClass = "Wizard"
	local classResult = CharacterValidator.validateAll({ unknownClass }, packs)
	expect(not classResult.ok and containsError(classResult.errors, "unknown combat class"), "unknown combat classes are rejected")
end

expect(#PilotCharacters == 2, "pilot definition list contains only А and Б")

if failures > 0 then
	error(string.format("%d validation check(s) failed.", failures))
end

print(string.format("All Phase 2 validation checks passed (%d characters).", #CharacterRegistry.getAll()))
