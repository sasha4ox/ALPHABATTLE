--!strict

local GameTypes = require(script.Parent.Parent.Types.GameTypes)

-- Provisional values for the later combat phase. Nothing reads these during Phase 2.
-- Per-character stats come from the character registry, not from alphabet-specific combat code.
local CombatConfig: GameTypes.CombatTuning = table.freeze({
	updateInterval = 0.1,
	detectionRange = 100,
})

return CombatConfig
