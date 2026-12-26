--!strict

-- Language codes such as "uk" or "en". Open-ended so new language packs can add codes as data.
export type LanguageId = string

-- Stable identifier in the form "<language>:<key>", for example "uk:A" or "en:A".
-- The key must not depend on the letter's position in an alphabet.
export type CharacterId = string

-- A Unicode grapheme cluster, which may contain several code points.
export type Grapheme = string

export type TeamSide = "Player" | "AI"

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

return {}
