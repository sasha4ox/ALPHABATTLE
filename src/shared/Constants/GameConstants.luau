--!strict

local GameTypes = require(script.Parent.Parent.Types.GameTypes)

local ukrainian: GameTypes.LanguageId = "uk"
local english: GameTypes.LanguageId = "en"
local player: GameTypes.TeamSide = "Player"
local ai: GameTypes.TeamSide = "AI"

local GameConstants = {
	GameName = "ALPHABATTLE",
	Phase = 2,
	Languages = table.freeze({
		Ukrainian = ukrainian,
		English = english,
	}),
	CharacterIdSeparator = ":",
	Teams = table.freeze({
		Player = player,
		AI = ai,
	}),
	CombatClasses = table.freeze({
		Attacker = "Attacker" :: GameTypes.CombatClass,
		Tank = "Tank" :: GameTypes.CombatClass,
	}),
	Rarities = table.freeze({
		Common = "Common" :: GameTypes.Rarity,
		Uncommon = "Uncommon" :: GameTypes.Rarity,
		Rare = "Rare" :: GameTypes.Rarity,
		Epic = "Epic" :: GameTypes.Rarity,
		Legendary = "Legendary" :: GameTypes.Rarity,
	}),
	AbilityKinds = table.freeze({
		Melee = "Melee" :: GameTypes.AbilityKind,
		Ranged = "Ranged" :: GameTypes.AbilityKind,
		Defense = "Defense" :: GameTypes.AbilityKind,
		Support = "Support" :: GameTypes.AbilityKind,
	}),
	WeaponKinds = table.freeze({
		Sword = "Sword" :: GameTypes.WeaponKind,
		Shield = "Shield" :: GameTypes.WeaponKind,
	}),
	UnlockKinds = table.freeze({
		Starter = "Starter" :: GameTypes.UnlockKind,
		Wins = "Wins" :: GameTypes.UnlockKind,
		Collection = "Collection" :: GameTypes.UnlockKind,
	}),
	PlaceholderSilhouettes = table.freeze({
		LetterA = "letter-A" :: GameTypes.PlaceholderSilhouette,
		LetterBe = "letter-Be" :: GameTypes.PlaceholderSilhouette,
	}),
}

return table.freeze(GameConstants)
