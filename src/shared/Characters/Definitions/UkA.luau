--!strict

local GameTypes = require(script.Parent.Parent.Parent.Types.GameTypes)
local GameConstants = require(script.Parent.Parent.Parent.Constants.GameConstants)

-- Pilot Attacker. The stable id uk:A is independent of alphabet position.
local UkA: GameTypes.CharacterDefinition = {
	id = "uk:A",
	languageId = GameConstants.Languages.Ukrainian,
	letterGlyph = "А",
	lowercaseGlyph = "а",
	characterName = "А",
	rarity = GameConstants.Rarities.Common,
	combatClass = GameConstants.CombatClasses.Attacker,
	health = 100,
	damage = 14,
	attackSpeed = 1.5,
	movementSpeed = 18,
	ability = table.freeze({
		id = "sword_slash",
		displayName = "Sword Slash",
		kind = GameConstants.AbilityKinds.Melee,
		weapon = GameConstants.WeaponKinds.Sword,
		range = 6,
	}),
	unlockRequirements = table.freeze({
		kind = GameConstants.UnlockKinds.Starter,
		winsRequired = 0,
	}),
	model = table.freeze({
		assetPath = "assets/characters/uk/A",
		placeholderSilhouette = GameConstants.PlaceholderSilhouettes.LetterA,
	}),
}

return table.freeze(UkA)
