# Package AngelScript changes

Script overlays use the game's `Script/` mount paths. Preserve each edited file's relative path. For example, a changed `Script/Scenario/Map/MapEvent09.as` should mount as:

```text
../../../MadeInAbyss-BSFD/Script/Scenario/Map/MapEvent09.as
```

Use UnrealPak from a compatible Unreal installation to build a pak from a response file. Each response-file entry maps a source file to its intended mount path. Consult your UnrealPak version's help for invocation options.

Include only changed scripts and any new files needed by them. Keep an unmodified baseline for comparison. Two mods that replace the same script path conflict; pak ordering cannot merge their source changes.

## Load and test

The tested script-overlay loading approach uses the shipping executable with **`-as-development-mode`**. The SDK's AngelScript reference module is not the original script runtime.

1. Add the pak to the game's `Content/Paks/` folder using an appropriate patch-pak name and load order.
2. Restart the game after changing the pak.
3. Check startup and script errors, then enter the map and scenario affected by the edit.
4. Test with a backed-up or separate save. A title-screen launch does not exercise scenario logic.
5. Remove the pak to roll back the overlay. Changes already written to a save may remain.

Verify compatibility with the target game build; this workflow does not establish that every script or scenario supports arbitrary edits.
