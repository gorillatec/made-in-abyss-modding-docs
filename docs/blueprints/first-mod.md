# First Blueprint mod: a visible startup message

Build a small actor that displays a temporary widget. This exercises cooking, package paths and Blueprint loading before introducing game-specific functions or replacing recovered logic.

Use the UE4.25.4 SDK and a working UE4SS installation for this game. Generic UE4SS support does not guarantee that every loader release works with every game build.

## Create the assets

1. In the Content Browser, create `Content/Mods/AbyssHello/`.
2. In that folder, create **Blueprint Class → Actor**, named **`ModActor`**.
3. Create **User Interface → Widget Blueprint**, named **`WBP_Hello`**.
4. In its Designer, add a Text Block reading “AbyssHello loaded”. Give it a visible color and size, place it near the top center, and anchor it there. A Canvas Panel can hold the text.
5. Compile and save both assets.

Use this exact spelling for the first test. The default loader looks for a generated actor class under `/Game/Mods/<PakName>/ModActor`. [UE4SS Blueprint loader source](https://github.com/UE4SS-RE/RE-UE4SS/blob/main/assets/Mods/BPModLoaderMod/Scripts/main.lua)

## Connect the actor graph

In `ModActor`, build this execution chain:

```text
Event BeginPlay
  → Delay (1.0 seconds)
  → Create Widget (Class: WBP_Hello)
  → Add to Viewport
  → Delay (4.0 seconds)
  → Remove from Parent
```

Connect **Get Player Controller (Player Index 0)** to Create Widget's **Owning Player** input. Save Create Widget's return value into a `HelloWidget` variable and use that variable as the target for both widget operations. Check that the controller and widget are valid before using them. If no controller exists yet, skip this demonstration instead of accessing an invalid object.

The delay is a simple demonstration, not a general initialization contract. For a real mod, wait for the particular object you need, using a suitable event or a bounded retry.

Leave input mode and cursor behavior alone for this passive message. It should disappear while the player remains able to play. A modal dialogue needs explicit input capture and restoration; see [dialogue and input](../guides/dialogue-and-input.md).

## Check and package

Temporarily place `ModActor` in a test level and play it to check the widget. The test level is an editor aid and does not belong in this mod's pak. Compile and save, then follow [Cook and package a mod](../info/packaging.md).

Ship only the cooked actor and widget packages, plus new dependencies you deliberately added. Name the pak **`AbyssHello.pak`** and install it under `Content/Paks/LogicMods/`. Enable `BPModLoaderMod` in your UE4SS `Mods/mods.txt` configuration if disabled:

```text
BPModLoaderMod : 1
```

Do not add duplicate entries. Restart, enter a playable map, and look for the message. Consult the UE4SS log if it does not appear; repeated manual spawning can hide a loading problem.

## Extend it

Once the message works in the shipping game, replace the demonstration with a small [game-data lookup](../guides/items-and-depth.md). Keep new behavior in your mod actor where practical. Replacing an existing recovered Blueprint also replaces its serialized implementation, including any missing behavior in that recovery.

Record editor checks and game checks separately. This is a recipe to build and test, not a prevalidated mod download.
