# Cook and package a mod

Keep the SDK as your working project. Create a **separate staging folder containing only your changed assets and new dependencies**, then turn that folder into a pak. Unchanged game assets stay in the SDK for editing and references; they do not belong in your release.

This guide targets **Unreal Engine 4.25.4 and the Windows game**. It describes a content-only mod, not a replacement game executable.

## Choose your workflow

| Mod type | Asset location | How it starts |
| --- | --- | --- |
| Replace a texture, material, table or Blueprint | Exact original package path and object name | The game loads that path and receives your replacement |
| Add a Blueprint actor | `Content/Mods/<ModName>/ModActor` | UE4SS's Blueprint loader spawns it |
| Change an AngelScript scenario | Exact original `Script/...` path | The game's script runtime; see [script packaging](../angelscript/packaging.md) |

Start with [a small Blueprint mod](../blueprints/first-mod.md) or [replace one asset](../blueprints/replacement-mod.md), then return here to cook it.

## 1. Record the files you intend to ship

List each asset you created or deliberately changed. Use **Copy Reference** in the Content Browser to obtain its package and object name:

```text
Blueprint'/Game/Mods/AbyssHello/ModActor.ModActor'
WidgetBlueprint'/Game/Mods/AbyssHello/WBP_Hello.WBP_Hello'
```

`/Game/` corresponds to the project's `Content/` folder. `ModActor_C` is the generated class name used by the loader; the asset is named `ModActor`.

Use **Reference Viewer** to inspect dependencies. Include new or intentionally modified textures, materials, widgets and other assets needed by your mod. References to unchanged assets already shipped with the game normally resolve from its installed paks. Do not distribute recovered reference shells just because the cooker processed them.

Do not compare cooked bytes against original game files to identify edits: recooking can change bytes even when you did not edit an asset. Your intended asset list is the release allowlist.

## 2. Set up the cook in UE4.25.4

Open **Edit → Project Settings → Packaging** and expand the advanced settings. These values are for the manual, selective pak workflow below.

| Setting | Value | Reason |
| --- | --- | --- |
| Blueprint Nativization Method | **Disabled** | Keep Blueprint bytecode; do not generate replacement native game modules |
| Share Material Shader Code | **Off** | Keep shader code with cooked materials instead of relying on a separate shared shader library |
| Shared Material Native Libraries | **Off** | Avoid a separate native shader-library dependency |
| Cook everything in the project content directory | **Off** | Avoid requesting the entire recovered SDK |
| Cook only maps | **Off** | Only modifies “cook everything”; it is not an asset-selection filter |
| Additional Asset Directories to Cook | Your folder, e.g. `/Game/Mods/AbyssHello` | Include assets even when no map references them |
| List of maps to include in a packaged build | Only deliberately needed maps | Do not add every recovered world for a UI or texture mod |
| Generate Chunks | **Off** | Select files explicitly instead of assigning chunks |
| Use Pak File | **Off** for a full Package Project fallback | Obtain loose files; cook-only does not create the final pak either way |

Under **Project Settings → Crypto**, leave pak signing and encryption disabled for this workflow. Keep the SDK's rendering configuration unless your mod requires a change. Restart the editor after changing settings that request it.

These shader and cook options were checked against UE4.25's packaging settings. A Palworld UE5 tutorial's **Use Io Store** instructions are not part of this UE4.25 workflow. Enabling “cook everything” for a tiny blank replacement project also does not make it appropriate for a full recovered SDK.

## 3. Cook the assets

Compile changed Blueprints, resolve errors, and **Save All**. Select **File → Cook Content for Windows**. Wait for completion and check the Output Log for errors. Cooking converts editor assets into the platform format. **Asset Actions → Export** produces interchange files such as images or FBX, not a game-ready mod. [Epic: packaging and cooking](https://dev.epicgames.com/documentation/en-us/unreal-engine/packaging-projects?application_version=4.27)

For a focused command-line cook, open PowerShell in the SDK folder. Set `$EngineRoot` to your UE4.25 installation folder, then run:

```powershell
$Project = (Resolve-Path './MadeInAbyss_SDK.uproject').Path
$ModDirectory = (Resolve-Path './Content/Mods/AbyssHello').Path
& "$EngineRoot/Engine/Binaries/Win64/UE4Editor-Cmd.exe" $Project `
    -run=Cook -TargetPlatform=WindowsNoEditor "-CookDir=$ModDirectory" `
    -unattended -stdout -UTF8Output
if ($LASTEXITCODE -ne 0) { throw 'Cook failed; inspect the cook log.' }
```

`-CookDir` is supported by UE4.25's cook commandlet. Substitute the smallest relevant directory for a replacement. Project settings, default maps and dependencies can still add packages: this is **not** the final shipping-file filter. Epic documents the cook commandlet and WindowsNoEditor target in its [content cooking guide](https://dev.epicgames.com/documentation/en-us/unreal-engine/content-cooking?application_version=4.27).

The usual UE4.25 output is:

```text
Saved/Cooked/WindowsNoEditor/<ProjectName>/Content/
```

Use the location printed by the cook log if it differs. Take files from the successful current cook. A package can produce a `.uasset` or `.umap` with companion `.uexp` and `.ubulk` files. **Keep every companion actually produced for each selected package.** Never substitute the uncooked file from the project's `Content/` folder.

If using **File → Package Project → Windows → Windows (64-bit)** instead, keep Use Pak File off and take files from the staged project's `Content/` directory. That route also builds a standalone executable and may require a game target build. Its executables, DLLs and prerequisites do not belong in this content mod; cook-only avoids that extra step.

## 4. Build a clean staging folder

Create a separate `ModRelease/` folder outside the SDK. Copy only selected cooked packages, retaining everything beneath `Content/`:

```text
ModRelease/
├── PakRoot/
│   └── MadeInAbyss-BSFD/
│       └── Content/
│           └── Mods/
│               └── AbyssHello/
│                   ├── ModActor.uasset
│                   ├── ModActor.uexp
│                   ├── WBP_Hello.uasset
│                   └── WBP_Hello.uexp
└── pak-response.txt
```

Include `.ubulk` too if produced. The mount root must use the game's **`MadeInAbyss-BSFD`**, even though the editor project is named `MadeInAbyss_SDK`. Do not rename the SDK or its native modules to fix an archive path.

Exclude unmodified game content, test maps, SDK binaries, `Source/`, `Intermediate/`, editor helpers and logs. This simple actor mod also does not need to replace the game's `AssetRegistry.bin`; advanced mods relying on asset discovery need their own tested registration strategy.

A replacement stays at its original path instead of moving under `Mods/`. Plugin assets have their own mount roots; do not rewrite those as `/Game/` assets.

## 5. Create and inspect the pak

Open PowerShell in `ModRelease/`. Create `pak-response.txt` as UTF-8 text, with one entry per staged file:

```text
"PakRoot/MadeInAbyss-BSFD/Content/Mods/AbyssHello/ModActor.uasset" "../../../MadeInAbyss-BSFD/Content/Mods/AbyssHello/ModActor.uasset"
"PakRoot/MadeInAbyss-BSFD/Content/Mods/AbyssHello/ModActor.uexp" "../../../MadeInAbyss-BSFD/Content/Mods/AbyssHello/ModActor.uexp"
"PakRoot/MadeInAbyss-BSFD/Content/Mods/AbyssHello/WBP_Hello.uasset" "../../../MadeInAbyss-BSFD/Content/Mods/AbyssHello/WBP_Hello.uasset"
"PakRoot/MadeInAbyss-BSFD/Content/Mods/AbyssHello/WBP_Hello.uexp" "../../../MadeInAbyss-BSFD/Content/Mods/AbyssHello/WBP_Hello.uexp"
```

The left side is the input file; the right is its destination in the game's virtual filesystem. Edit the list to match the actual output. Avoid a wildcard over the SDK or entire cooked output.

With `$EngineRoot` set as above, run:

```powershell
$UnrealPak = "$EngineRoot/Engine/Binaries/Win64/UnrealPak.exe"
$StageRoot = (Resolve-Path './PakRoot').Path.Replace('\', '/')
$Response = Join-Path (Get-Location) 'pak-response-resolved.txt'
$Pak = Join-Path (Get-Location) 'AbyssHello.pak'
(Get-Content './pak-response.txt' -Raw).Replace('"PakRoot/', '"' + $StageRoot + '/') |
    Set-Content $Response -Encoding UTF8
& $UnrealPak $Pak "-Create=$Response"
if ($LASTEXITCODE -ne 0) { throw 'Pak creation failed.' }
& $UnrealPak $Pak -List
& $UnrealPak $Pak -Test
```

UnrealPak can resolve relative paths from its engine directory instead of your shell's working folder. This block resolves the input and output locations explicitly while leaving virtual destinations unchanged. The generated `pak-response-resolved.txt` contains your local paths: keep it local, outside the distributed mod.

Check both the **mount point and relative entry names**: UnrealPak may display their common prefix separately. Together they must produce the destinations above. Compare entry count and names against your allowlist. `-Test` checks archive integrity; it cannot prove Blueprint compatibility or gameplay behavior.

For this example, expect **four files**, or more if you deliberately added companions or dependencies. Treat “Failed to load response file”, missing-input warnings, or zero files as a failed build even if the tool exits successfully.

## 6. Install and test

Close the game before changing paks. Locate its installation through Steam's **Manage → Browse local files**, then use its inner `MadeInAbyss-BSFD/Content/Paks/` directory.

| Mod | Pak name and destination | Requirement |
| --- | --- | --- |
| Example Blueprint mod | `Content/Paks/LogicMods/AbyssHello.pak` | Working UE4SS with `BPModLoaderMod` enabled |
| Existing-asset replacement | `Content/Paks/YourReplacement_P.pak` | Original package paths; verify priority against other patches |
| AngelScript overlay | See [script packaging](../angelscript/packaging.md) | Script-specific launch/runtime requirements |

The default UE4SS loader maps `AbyssHello.pak` to `/Game/Mods/AbyssHello/ModActor.ModActor_C`. **Do not append `_P`** to this example's filename without changing its folder or configuring the loader: the default asset path comes from the pak filename. [UE4SS loader implementation](https://github.com/UE4SS-RE/RE-UE4SS/blob/main/assets/Mods/BPModLoaderMod/Scripts/main.lua)

Start with one mod enabled. Verify the changed feature, enter another map, and repeat the action. A new actor asset does not run merely because it is packaged; a loader or existing reference must instantiate it. Test removal, and use a backed-up save when changing gameplay state.

Distribute the **final pak and a short README** listing installation, dependencies, supported game build, conflicts and removal. Offer editor source separately if useful. Exclude staging files and machine-specific paths.

## Troubleshooting

| Symptom | Check first |
| --- | --- |
| Nothing happens | Pak mounted, actor folder matches filename, loader enabled, correct map/event exercised |
| Original asset still appears | Exact mount, object name, patch priority, another mod at the same path |
| Missing import or class error | Omitted new dependency, changed native signature, wrong engine, or reference shell shipped accidentally |
| Gray/checkerboard material | Current cooked material and companions, valid texture references, shader sharing disabled before recooking |
| Unrelated recovered assets fail to cook | Extra directories, default maps, hard references and always-cook rules; fix or isolate the cause |
| Pak is unexpectedly huge | Entire cook folder copied, unchanged dependencies included, or broad response-file wildcard |

## Related tutorials

[PalDocs' asset-swapping tutorial](https://github.com/Dytser/PalDocs/blob/master/docs/asset-swapping/PackagingInUE5.md) demonstrates original-path replacements and a PrimaryAssetLabel/chunk alternative. Its UE5.1.1 settings and Palworld project name are game-specific. Here, an explicit file list gives a recovered SDK a small, inspectable output without relying on a full-project chunk cook.

A successfully built archive still needs a game test for the particular assets and behavior you changed.
