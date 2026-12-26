--!strict

local GameTypes = require(script.Parent.Parent.Parent.Types.GameTypes)
local GameConstants = require(script.Parent.Parent.Parent.Constants.GameConstants)

-- Pilot Tank. The stable id uk:Б uses the letter glyph as its key, not alphabet position.
local UkBe: GameTypes.CharacterDefinition = {
	id = "uk:Б",
	languageId = GameConstants.Languages.Ukrainian,
	letterGlyph = "Б",
	lowercaseGlyph = "б",
	characterName = "Б",
	rarity = GameConstants.Rarities.Common,
	combatClass = GameConstants.CombatClasses.Tank,
	health = 240,
	damage = 9,
	attackSpeed = 0.7,
	movementSpeed = 8,
	ability = table.freeze({
		id = "shield_bash",
		displayName = "Shield Bash",
		kind = GameConstants.AbilityKinds.Melee,
		weapon = GameConstants.WeaponKinds.Shield,
		range = 5,
	}),
	unlockRequirements = table.freeze({
		kind = GameConstants.UnlockKinds.Starter,
		winsRequired = 0,
	}),
	model = table.freeze({
		assetPath = "assets/characters/uk/Be",
		placeholderSilhouette = GameConstants.PlaceholderSilhouettes.LetterBe,
	}),
}

return table.freeze(UkBe)
