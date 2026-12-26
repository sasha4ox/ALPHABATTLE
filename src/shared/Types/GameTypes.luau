--!strict

-- Language codes such as "uk" or "en". Open-ended so new language packs can add codes as data.
export type LanguageId = string

-- Stable identifier in the form "<language>:<key>", for example "uk:A" or "en:A".
-- The key must not depend on the letter's position in an alphabet.
export type CharacterId = string

-- A Unicode grapheme cluster, which may contain several code points.
-- A language-pack glyph may also be a multi-character grapheme such as "ДЖ".
export type Grapheme = string

export type TeamSide = "Player" | "AI"

export type CombatClass = "Attacker" | "Tank"

export type Rarity = "Common" | "Uncommon" | "Rare" | "Epic" | "Legendary"

export type AbilityKind = "Melee" | "Ranged" | "Defense" | "Support"

export type WeaponKind = "Sword" | "Shield"

export type UnlockKind = "Starter" | "Wins" | "Collection"

export type PlaceholderSilhouette = "letter-A" | "letter-Be"

export type LanguageSettings = {
	read uiLanguage: LanguageId,
	read learningLanguage: LanguageId,
}

export type CombatTuning = {
	-- Seconds between combat updates.
	read updateInterval: number,
	-- Distances are in Roblox studs.
	read detectionRange: number,
}

export type LetterForms = {
	read uppercase: Grapheme,
	read lowercase: Grapheme,
}

export type LetterSound = {
	-- Phonetic value, stored separately from the letter name.
	read ipa: string,
	read phonetic: string,
}

export type ExampleWord = {
	read word: string,
	read meaning: string,
}

export type LetterAudioRefs = {
	read letterName: string,
	read letterSound: string,
	read exampleWords: { [string]: string },
}

export type LetterDefinition = {
	-- Stable key used by language-pack lookups. Independent of alphabet order.
	read key: string,
	read languageId: LanguageId,
	read localizedName: string,
	read letterName: string,
	read sound: LetterSound,
	read forms: LetterForms,
	read exampleWords: { ExampleWord },
	read audio: LetterAudioRefs,
}

export type LanguagePack = {
	read id: LanguageId,
	read displayName: string,
	read nativeName: string,
	read letters: { LetterDefinition },
	-- Extra grapheme units such as digraphs. Glyphs may contain several characters.
	read graphemeUnits: { LetterDefinition },
}

export type AbilityConfig = {
	read id: string,
	read displayName: string,
	read kind: AbilityKind,
	read weapon: WeaponKind,
	-- Attack reach in Roblox studs.
	read range: number,
}

export type UnlockRequirements = {
	read kind: UnlockKind,
	read winsRequired: number,
}

export type CharacterModelRefs = {
	read assetPath: string,
	read placeholderSilhouette: PlaceholderSilhouette,
}

export type CharacterDefinition = {
	read id: CharacterId,
	read languageId: LanguageId,
	read letterGlyph: Grapheme,
	read lowercaseGlyph: Grapheme,
	read characterName: string,
	read rarity: Rarity,
	read combatClass: CombatClass,
	read health: number,
	read damage: number,
	-- Attacks per second.
	read attackSpeed: number,
	-- Movement speed in Roblox studs per second.
	read movementSpeed: number,
	read ability: AbilityConfig,
	read unlockRequirements: UnlockRequirements,
	read model: CharacterModelRefs,
}

export type ValidationResult = {
	read ok: boolean,
	read errors: { string },
}

return {}
