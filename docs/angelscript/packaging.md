# Package AngelScript changes

Script overlays use the game's `Script/` mount paths. Preserve each edited file's relative path. For example, a changed `Script/Scenario/Map/MapEvent09.as` should mount as:

```text
../../../MadeInAbyss-BSFD/Script/Scenario/Map/MapEvent09.as
```

These are raw source overlays: **do not cook `.as` files as Unreal assets**. Stage the edited file under `PakRoot/MadeInAbyss-BSFD/Script/Scenario/Map/MapEvent09.as`. Its response-file entry is:

```text
"PakRoot/MadeInAbyss-BSFD/Script/Scenario/Map/MapEvent09.as" "../../../MadeInAbyss-BSFD/Script/Scenario/Map/MapEvent09.as"
```

Follow [Create and inspect the pak](../info/packaging.md#5-create-and-inspect-the-pak) to resolve local input paths and run UnrealPak. Change the output name from `AbyssHello.pak` to your overlay name, for example `ScenarioChange_P.pak`, and use your script entries rather than the widget example. Skip the asset-cooking steps. The archive listing should contain only the scripts you chose and their required new files.

Include only changed scripts and any new files needed by them. Keep an unmodified baseline for comparison. Two mods that replace the same script path conflict; pak ordering cannot merge their source changes.

## Load and test

The tested script-overlay loading approach uses the shipping executable with **`-as-development-mode`**. The SDK's AngelScript reference module is not the original script runtime.

1. Add the pak to the game's `Content/Paks/` folder using an appropriate patch-pak name and load order.
2. Restart the game after changing the pak.
3. Check startup and script errors, then enter the map and scenario affected by the edit.
4. Test with a backed-up or separate save. A title-screen launch does not exercise scenario logic.
5. Remove the pak to roll back the overlay. Changes already written to a save may remain.

Verify compatibility with the target game build; this workflow does not establish that every script or scenario supports arbitrary edits.
