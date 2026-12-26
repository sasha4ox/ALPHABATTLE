# Architecture

## Responsibilities

- `src/shared` is replicated to clients through `ReplicatedStorage.Shared`. It holds configuration, types, constants, language packs, and the character registry. Secrets and authoritative player data do not belong here.
- `src/server` runs from `ServerScriptService.Server`. The server will own battle lifecycle, unit spawning, combat calculations, AI decisions, rewards, and player progression. Clients will send requests, and the server will validate them and decide the results.
- `src/client` runs from `StarterPlayer.StarterPlayerScripts.Client`. It will handle UI, camera, input, placement previews, visual effects, and audio.

The Rojo project maps only these three source directories, leaving Workspace and Lighting under the control of the Studio place. `assets/` stores source assets and is not synced yet. Placeholder letter models are built in code until authored assets exist.

## Data and languages

`CharacterRegistry` is the single source of truth for character definitions. Adding a letter mainly requires data, a language-pack entry, and a model or silhouette builder. Combat code will later read generic stats from this registry.

Character IDs are namespaced and stable, such as `uk:A` and `uk:Б`. The key after the colon is chosen once and does not depend on alphabet order. `uk:A` is the Ukrainian letter А; `en:A` would be a different character if English pilots are added later. Luau has no template-literal types, so `CharacterId` and `LanguageId` remain documented string aliases, and validation checks their format.

Letter glyphs are strings so they can represent Unicode grapheme clusters, including multi-character graphemes. Language packs store letter names separately from phonetic sounds. Each letter also has localized names, uppercase and lowercase forms, example words, and audio references.

Ukrainian is the first complete language pack. English is present only as scaffolding for the shared schema. Combat code will use generic character stats and must not contain alphabet-specific content.

The UI language and the learning language are separate settings. Both default to Ukrainian, and a player will later be able to change either one independently.

## Characters and models

Phase 2 ships two pilot characters:

- `uk:A`, letter А, Attacker: fast melee fighter with a sword, moderate health, and high movement speed.
- `uk:Б`, letter Б, Tank: heavy defensive fighter with a shield, high health, and low movement speed.

Placeholder builders assemble these characters from parts whose arrangement preserves the А and Б silhouettes. Faces, arms, and weapons stay small so the letter shape remains recognizable. The builders do not create generic humanoid bodies. Placeholder models stay part-light so later mobile battles can keep a stable part count.

On server start, validated templates are stored in `ServerStorage.CharacterTemplates` for later spawning. Phase 2 does not create an arena or start a battle.

## Validation

`CharacterRegistry.validate()` checks language packs and character definitions together. It rejects missing fields, duplicate IDs, mismatched language IDs, and unknown combat classes. The same validators can run on custom tables, which is how the automated checks exercise failure cases.

From the repository root:

```sh
python tools/validate.py
```

The script needs a Luau CLI. Set the `LUAU` environment variable if `luau` is not on `PATH`.

## Visual direction

Each character's body must have the physical shape of its letter, and its silhouette must remain recognizable without a text label. Arms, legs, faces, armor, and weapons should complement the letter without hiding its shape. This applies to the simple placeholder models as well as to final models.

## Mobile-first compatibility

ALPHABATTLE must fully support Roblox mobile platforms from the beginning. Mobile compatibility is a core architectural requirement, not a later optimization task. All gameplay features must remain accessible on both PC and mobile.

Supported platforms:

- Windows PC
- Android smartphones and tablets
- iPhone and iPad

Requirements:

1. Use responsive UI layouts that adapt to different screen sizes and aspect ratios.
2. Support touchscreen input using Roblox `UserInputService` and `ContextActionService` where appropriate.
3. Never rely exclusively on mouse and keyboard.
4. Army placement must work naturally with touch input.
5. Camera controls must support mobile gestures, including pinch-to-zoom and touch-based camera movement.
6. Use sufficiently large touch targets and readable text.
7. Optimize character models, animations, physics, particles, and rendering for mobile hardware.
8. Avoid unnecessary physics simulation and excessive active parts.
9. Design battle systems to maintain stable performance on lower-end mobile devices.
10. Test layouts and gameplay using Roblox Studio Device Emulator.

## Phase 2 boundary

Phase 2 adds the character registry, Ukrainian language-pack foundations, pilot definitions, letter-shaped placeholder builders, and data validation. Arena construction, spawning into a battle, movement, combat, battle end, and restart belong to Phase 3. `CombatConfig.luau` still contains only provisional general tuning values and is not used yet.
