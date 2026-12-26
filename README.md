# ALPHABATTLE

ALPHABATTLE is a Roblox strategy game for children aged 4–8. Players will collect letter-shaped characters, position their armies, and watch automatic battles against AI. Ukrainian is the first learning language, and the project is designed to support multiple languages.

**Current status: Phase 1, foundation only.** This milestone sets up the project structure, Rojo synchronization, shared types, and startup scripts. A battle is not playable yet.

## Requirements

- [Rokit](https://github.com/rojo-rbx/rokit), which installs the tools pinned in `rokit.toml`
- [Roblox Studio](https://create.roblox.com/) on Windows or macOS
- Git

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

## Manual Studio checks

These checks need to be done in Roblox Studio:

1. After connecting, confirm in Explorer that:
   - `ReplicatedStorage/Shared` contains `Characters`, `Config`, `Constants`, `Languages`, `Types`, and `Utilities`.
   - `ServerScriptService/Server` contains the `Main` Script and the `Services` folder.
   - `StarterPlayer/StarterPlayerScripts/Client` contains the `Main` LocalScript and the `Controllers` and `UI` folders.
2. Open **View → Output** and start a play test with **Play**.
3. Confirm that Output shows these two messages and no errors from the project scripts:
   ```text
   [ALPHABATTLE] Server foundation loaded (Phase 1). Learning language: uk.
   [ALPHABATTLE] Client foundation loaded (Phase 1). UI language: uk.
   ```
   The order of the messages may vary.
4. Check that Studio's Script Analysis reports no type errors in the synced scripts.
5. Stop the play test. To keep the synced content in a place file, save the place in Studio.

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
src/
  shared/              Config, Languages, Characters, Types, Constants, Utilities
  server/              Main.server.luau and Services
  client/              Main.client.luau, Controllers, and UI
```

Empty directories contain a `.gitkeep` file so Git preserves them for later phases. See [the architecture note](docs/architecture.md) for details.

The next milestone, Phase 2, adds the character registry, the foundations of the Ukrainian language pack, and pilot definitions for А and Б.
