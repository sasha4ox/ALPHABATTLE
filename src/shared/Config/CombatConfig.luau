--!strict

local GameTypes = require(script.Parent.Parent.Types.GameTypes)

-- Provisional values for the later combat phase. Nothing reads these during Phase 1.
-- Per-character stats (health, damage, attack speed, range) will come from character data.
local CombatConfig: GameTypes.CombatTuning = table.freeze({
	updateInterval = 0.1,
	detectionRange = 100,
})

return CombatConfig
