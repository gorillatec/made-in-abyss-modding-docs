# Objects and systems

[Docs home](../README.md) · [Function recipes](function-recipes.md)

Obtain the object already used by the running game. Constructing another controller, game instance, or native widget does not attach you to the player’s existing session.

## The main paths

### Player and controller

```mermaid
%%{init: {"themeVariables": {"fontSize": "18px"}, "flowchart": {"useMaxWidth": false, "htmlLabels": true, "nodeSpacing": 24, "rankSpacing": 38}}}%%
flowchart TD
    PC[Get Player Controller 0] --> C[Cast to MIAPlayerController]
    C --> INPUT[Input queries]
    C --> W[EventPartsWidget]
    PC --> PAWN[Get Controlled Pawn]
    PAWN --> P[Cast to MIAPlayerBase]
    P --> BP[Backpack component]
    P --> STATUS[StatusManager]
    P --> HEALTH[Health getters]
```

### World and party

```mermaid
%%{init: {"themeVariables": {"fontSize": "18px"}, "flowchart": {"useMaxWidth": false, "htmlLabels": true, "nodeSpacing": 24, "rankSpacing": 38}}}%%
flowchart TD
    M[ModActor in the gameplay world] --> GI[Get Game Instance]
    GI --> G[Cast to MIAGameInstance]
    G --> FLOOR[Floor and map data]
    G --> GS[GimmickState]
    M --> GM[Get Game Mode]
    GM --> MODE[Cast to MIAGameModeBase]
    MODE --> PARTY[Party and delegates]
```

Diagram labels are shortened for readability; the table below lists the corresponding members. Wide diagrams scroll horizontally instead of shrinking their text.


Arrows here mean **a way to obtain or use a reference**, not a recovered sequence of internal game calls. `Get Player Controller`, `Get Controlled Pawn`, `Get Game Instance`, and `Get Game Mode` are engine nodes. The typed members are from the local SDK.

## Reference recipes

| Needed object | Starting node / reference | Cast or member | What becomes available |
| --- | --- | --- | --- |
| Local controller | Engine `Get Player Controller`, index 0 for this single-player game | `MIAPlayerController` | Mapped input queries, menu flags, `EventPartsWidget` |
| Player actor | Controller’s controlled pawn, or engine `Get Player Pawn` | `MIAPlayerBase` | Item queries, backpack, status, player behavior |
| Game instance | Engine `Get Game Instance` with gameplay context | `MIAGameInstance` | Current floor, map number, persistent/session-facing data |
| Game mode | Engine `Get Game Mode` | `MIAGameModeBase` | Party members and game-mode components |
| Message widget | Valid `MIAPlayerController` | `EventPartsWidget` | The existing game widget’s message functions |
| Backpack component | Valid `MIAPlayerBase` | `GetBackPackComponent()` | `MIABagInterface` implemented by the component |
| Character status | Valid `MIAPlayerBase` | `StatusManager` | `MIACharacterStatus` functions |
| Gimmick state | Valid `MIAGameInstance` | `GimmickState` | Stored placed/dropped/collecting state records |

`MIAGameInstance.GetGameInstance()` is also declared as a static convenience function. The explicit engine getter plus cast is useful while learning because it makes the source world and failed-cast branch visible.

Check validity after casts and before using object fields. At startup, during travel, or before possession, a controller can exist while its pawn or UI is still missing. Skip the action or retry on a later event/timer rather than looping synchronously until it appears.

## Why inherited functions seem to disappear

The relevant player chain in these headers is:

```text
ACharacter (Engine)
  AMIACharacterBase
    AMIASeekerNPCBase
      AMIASeekerBase
        AMIAPlayerBase
```

[MIACharacterBase](../reference/MadeInAbyss/MIACharacterBase.md) declares `GetHealth`, `GetMaxHealth`, and common character behavior. [MIASeekerBase](../reference/MadeInAbyss/MIASeekerBase.md) adds `HoldingItemManagerComponent` and `ModularCharacterComponent`. [MIAPlayerBase](../reference/MadeInAbyss/MIAPlayerBase.md) adds the player’s backpack, status manager, and input-related state.

Do not substitute a class default object for the live actor. `GetDefaultObject` / `GetCDO` describe defaults; they do not return the currently possessed player’s health or inventory.

## Where each module fits

| Module | What its declarations expose | Start with |
| --- | --- | --- |
| MadeInAbyss | Game actors, UI, inventory, data libraries, combat, mapping, quests, and input | [Module index](../reference/MadeInAbyss/README.md) |
| USoundPlugin | Sound playback, handles, audio information, and animation notifies | [USoundObject](../reference/USoundPlugin/USoundObject.md) |
| LoadingScreen | Loading-screen widget and start/stop helpers | [LibLoadingScreen](../reference/LoadingScreen/LibLoadingScreen.md) |
| MIAAlt | An animation modifier notification interface | [Module index](../reference/MIAAlt/README.md) |
| AngelscriptCode | Reflected script-support, input/widget mixins, and support types | [Module index](../reference/AngelscriptCode/README.md) |
| CascadeExtensionPlugin | Custom particle modules and particle/mesh data providers | [Module index](../reference/CascadeExtensionPlugin/README.md) |

These are groupings from the exposed declarations. Availability varies by SDK release. Check the supplied content before depending on a particular asset or implementation.
