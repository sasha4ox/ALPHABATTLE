# Architecture

## Responsibilities

- `src/shared` is replicated to clients through `ReplicatedStorage.Shared`. It holds configuration, types, and constants that both the server and clients can read. Secrets and authoritative player data do not belong here.
- `src/server` runs from `ServerScriptService.Server`. The server will own battle lifecycle, unit spawning, combat calculations, AI decisions, rewards, and player progression. Clients will send requests, and the server will validate them and decide the results.
- `src/client` runs from `StarterPlayer.StarterPlayerScripts.Client`. It will handle UI, camera, input, placement previews, visual effects, and audio.

The Rojo project maps only these three source directories, leaving Workspace and Lighting under the control of the Studio place. `assets/` stores source assets and is not synced yet; how assets reach Roblox will be decided when the first assets are created.

## Data and languages

Characters will be data-driven. In Phase 2, a character registry will become the single source of truth for character definitions, so adding a letter mainly requires data and assets. Character IDs are namespaced, such as `uk:A` and `en:A`, and remain stable regardless of alphabet order. Luau has no template-literal types, so `CharacterId` and `LanguageId` are documented string aliases; Phase 2 validation will check their format. Keeping language IDs open allows new language packs to be added without changing shared types.

Letter glyphs are strings so they can represent Unicode grapheme clusters, including multi-character graphemes. Language packs will store letter names separately from phonetic sounds. Combat code will use generic character stats and must not contain alphabet-specific content.

The UI language and the learning language are separate settings. Both default to Ukrainian, and a player will later be able to change either one independently.

## Visual direction

Each character's body must have the physical shape of its letter, and its silhouette must remain recognizable without a text label. Arms, legs, faces, armor, and weapons should complement the letter without hiding its shape. This applies to the simple placeholder models planned for later phases as well as to final models.

## Phase 1 boundary

Phase 1 establishes the toolchain, source layout, and shared foundations so later work can start from a project that syncs correctly. Character definitions, language packs, and battles are deferred to the phases assigned to them, keeping this checkpoint small enough to review. `CombatConfig.luau` contains only provisional general tuning values and is not used yet.
