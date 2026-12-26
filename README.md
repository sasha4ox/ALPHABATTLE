# ALPHABATTLE

ALPHABATTLE is a Roblox strategy game for children aged 4–8. Players will collect letter-shaped characters, position their armies, and watch automatic battles against AI. Ukrainian is the first learning language, and the project is designed to support multiple languages. The game must work on Windows PC, Android, iPhone, and iPad from the beginning, with every gameplay feature available on both PC and mobile.

**Current status: Phase 2, character foundation.** The project has a validated character registry, Ukrainian language-pack foundations, and pilot definitions for А and Б. A battle is not playable yet.

## Requirements

- [Rokit](https://github.com/rojo-rbx/rokit), which installs the tools pinned in `rokit.toml`
- [Roblox Studio](https://create.roblox.com/) on Windows or macOS
- Git
- Python 3, used by the data-validation script
- A Luau CLI, used by the data-validation script

Rojo is pinned to version 7.7.1. The project has no other package dependencies.

## Setup

1. Install Rokit by following its [installation instructions](https://github.com/rojo-rbx/rokit#installation).
   - macOS or Linux:
     ```sh
     curl -sSf https://raw.githubusercontent.com/rojo-rbx/rokit/main/scripts/install.sh | bash
     ```
   - Windows PowerShell:
     ```powershell
     Invoke-RestMethod https://raw.githubusercontent.com/rojo-rbx/rokit/main/scripts/install.ps1 | Invoke-Expression
     ```
   - Reopen your terminal if the `rokit` command is not available.

2. Clone the repository and install the pinned tools from the repository root, where `default.project.json` is located:
   ```sh
   git clone https://github.com/sasha4ox/ALPHABATTLE.git
   cd ALPHABATTLE
   rokit install
   ```
   If Rokit asks whether to trust `rojo-rbx/rojo`, confirm.

3. Install the matching Rojo plugin for Roblox Studio:
   ```sh
   rojo plugin install
   ```
   You can also install the Rojo plugin from the Roblox Creator Store. The plugin version should match Rojo 7.7.1.

4. Start the Rojo server and leave the terminal running:
   ```sh
   rojo serve default.project.json
   ```

5. Open Roblox Studio and create a new place from the **Baseplate** template, or open a place you saved previously.

6. In Studio, open the **Plugins** tab, select **Rojo**, and click **Connect**. The default address is `localhost:34872`. If Studio asks whether to accept changes, review them and accept.

## Validate character and language data

From the repository root:

```sh
python tools/validate.py
```

If the Luau CLI is not on `PATH`, set `LUAU` to the `luau` executable first. The checks confirm that the shipped registry is valid and that validation rejects missing fields, duplicate IDs, mismatched language IDs, and unknown combat classes.

## Manual Studio checks

These checks need to be done in Roblox Studio:

1. After connecting, confirm in Explorer that:
   - `ReplicatedStorage/Shared` contains `Characters`, `Config`, `Constants`, `Languages`, `Types`, and `Utilities`.
   - `ReplicatedStorage/Shared/Characters` contains the registry, validators, pilot definitions, and `Models/LetterPlaceholderBuilder`.
   - `ReplicatedStorage/Shared/Languages` contains `Ukrainian`, `English`, `LanguageRegistry`, and `LanguagePackValidator`.
   - `ServerScriptService/Server` contains the `Main` Script and the `Services` folder.
   - `StarterPlayer/StarterPlayerScripts/Client` contains the `Main` LocalScript and the `Controllers` and `UI` folders.
2. Open **View → Output** and start a play test with **Play**.
3. Confirm that Output shows these two messages and no errors from the project scripts:
   ```text
   [ALPHABATTLE] Server character foundation loaded (Phase 2). Learning language: uk. Characters: 2. Letters: 33.
   [ALPHABATTLE] Client character foundation loaded (Phase 2). UI language: uk. Characters: 2. Letters: 33.
   ```
   The order of the messages may vary.
4. In Explorer, open `ServerStorage/CharacterTemplates` and confirm that `uk:A` and `uk:Б` are letter-shaped models, not generic humanoids.
5. Check that Studio's Script Analysis reports no type errors in the synced scripts.
6. Stop the play test. To keep the synced content in a place file, save the place in Studio.

## Building and checking the project

```sh
rojo sourcemap default.project.json -o sourcemap.json
```

To build a place file that can be opened directly in Studio:

```sh
mkdir -p build
rojo build default.project.json -o build/ALPHABATTLE.rbxlx
```

In Windows PowerShell, use `New-Item -ItemType Directory -Force build` to create the directory. A directly built place contains only the mapped code and has no baseplate; live syncing into a Baseplate place is the recommended way to test.

## Project structure

```text
default.project.json   Rojo mappings
rokit.toml             Pinned development tools
assets/                Characters, animations, sounds, UI, and arenas (reserved)
docs/architecture.md   Architecture decisions
tools/                 Data-validation scripts
src/
  shared/              Config, Languages, Characters, Types, Constants, Utilities
  server/              Main.server.luau and Services
  client/              Main.client.luau, Controllers, and UI
```

Empty directories contain a `.gitkeep` file so Git preserves them for later phases. See [the architecture note](docs/architecture.md) for architecture decisions, including visual direction and mobile-first compatibility.

The next milestone, Phase 3, creates the arena, spawns А versus Б, and adds movement, combat, battle end, and restart.

## Character and language data

- Character IDs are namespaced, such as `uk:A` and `uk:Б`.
- `src/shared/Characters/CharacterRegistry.luau` is the lookup source of truth.
- `src/shared/Languages/Ukrainian.luau` stores letter names, phonetic sounds, example words, audio references, and uppercase and lowercase forms.
- English exists only as schema scaffolding.
