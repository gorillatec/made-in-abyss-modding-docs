# Items, ground pickups, and depth

[Docs home](../README.md) · [Dialogue and input](dialogue-and-input.md)

There are three separate item concepts: **database information**, **inventory data**, and **world actors**. Choose the path matching the question you are asking.

## Item connections

| Question | Connection | Result |
| --- | --- | --- |
| What is this item called? | Item ID → `MIADatabaseFunctionLibrary.GetItemName` | `FText` |
| What data describes it? | Item ID → `GetMIAItemInfomation` | `FMIAItemInfomation`, including Name, Kind, Weight, Explanation |
| What class asset is associated with it? | Item ID → `GetMIAItemBPInfo` → break `FMIAItemBPInfo` | `BP`, a soft actor-class reference |
| How many does the player hold? | Live `MIAPlayerBase` → `GetHasItemIdNum(ItemId)` | Integer count |
| Can the player accept it? | Live `MIAPlayerBase` → `CanAddItem(ID, Num)` | Boolean result |
| How is an item passed between functions? | `MakeMIAItem(ID, Num, Work)` | `FMIAItem` data |
| What ground interaction is available? | Live actor deriving from `MIAGimmickBase` | Interaction methods and gimmick state |

These functions and their exact signatures are in [MIADatabaseFunctionLibrary](../reference/MadeInAbyss/MIADatabaseFunctionLibrary.md), [MIAPlayerBase](../reference/MadeInAbyss/MIAPlayerBase.md), and [MIAGimmickBase](../reference/MadeInAbyss/MIAGimmickBase.md).

Do not connect an item’s `Index`, `Gid`, `IconId`, or a world actor’s `GimmickIndex` to a function expecting `ItemId` merely because each is an integer. [FMIAItemInfomation](../reference/MadeInAbyss/MIAItemInfomation.md) declares these as different fields; the dump does not establish that their values are interchangeable.

`Work` on `FMIAItem` is not explained by the dump. Preserve the value from the relevant game path rather than assuming it is always zero or always durability.

## Functions with the same name may change different state

Both [MIAPlayerBase.AddItem](../reference/MadeInAbyss/MIAPlayerBase.md#fn-additem) and [MIAGameInstance.AddItem](../reference/MadeInAbyss/MIAGameInstance.md#fn-additem) exist. [MIAStatusFunctionLibrary.PlayerAddItem](../reference/MadeInAbyss/MIAStatusFunctionLibrary.md#fn-playeradditem) additionally takes world/mode context and returns `EStorageSite`.

The signatures establish different owners and contracts. They do not reveal which function internally calls another. Calling all three for one pickup can duplicate work. Observe the game’s successful pickup and respond to it; do not grant the item again just to display a note.

Similarly, `MIAGimmickBase.Interact` is an action request with an overridable implementation. It is not a universal “pickup completed” event. Overlap, input, interaction start, and successful inventory transfer are different moments.

## Saved world state is another layer

```mermaid
%%{init: {"themeVariables": {"fontSize": "18px"}, "flowchart": {"useMaxWidth": false, "htmlLabels": true, "nodeSpacing": 24, "rankSpacing": 38}}}%%
flowchart TD
    GI[MIAGameInstance] --> STATE[GimmickState]
    STATE --> PLACED[GetPlacedItemState: MapNo, Index to bPicked]
    STATE --> COLLECT[GetCollectingState: MapNo, Index to CollectingState]
    STATE --> DROPPED[GetDroppedItemState: Index to item and transform]
```

[UMIAGimmickState](../reference/MadeInAbyss/MIAGimmickState.md) stores several different record families. `PlacedItemStates`, `CollectingStates`, and `DroppedItemStates` are not documented as interchangeable containers. Reading them can help understand persistence, but a changed `bPicked` value alone does not prove which actor caused the change or when a mod should display UI.

## Broken Mail Balloon: the connection already used by BalloonLetters

The adjacent BalloonLetters implementation currently identifies:

```text
Item ID: 4373
Actor class:
/Game/MadeInAbyss/Placeables/Gimmicks/BP_GM_ItemCollecting043.BP_GM_ItemCollecting043_C

Observed pickup hook used by the implementation:
/Game/MadeInAbyss/Core/Gimmicks/BPFL_Gimmick.BPFL_Gimmick_C:AddItems
```

These identifiers were read from the existing local configuration and pickup handler. They are game-asset/UE4SS connections, not newly added native SDK functions.

The handler checks success, the exact actor class, its `ItemId`, the local interacting pawn, and the transferred item list before queuing a note. It waits for the interaction to finish and checks that the player has not left the area. This is why simply watching any `AddItem` call or any increase in inventory is too broad for “a naturally occurring broken balloon picked up from the ground.”

The recovered catalog now includes serialized Blueprint fields and decoded calls from `BPFL_Gimmick::AddItems`. That evidence does not create a native “OnBrokenBalloonPickedUp” event node. For a separate Blueprint UI mod, a bridge from the established UE4SS pickup observer can notify your mod-owned actor/widget. Keep the actor/item/success filters when using that bridge, and inspect each asset's editor recovery status before expecting an original graph.

Spawning a new native `MIAGimmickBase`, or merely changing its `GimmickId`, does not recreate the balloon’s Blueprint mesh and gathering behavior. A development spawn must use the actual game class and its initialization requirements. The existing BalloonLetters development spawn is the reference for that separate workflow.

## Map ID, layer, and meters are different values

| Value you need | Source | What it means here |
| --- | --- | --- |
| Current map identifier | `LibLevel.GetMapIdByName(WorldContext)` or game-instance `PlayMapNo` | Map ID used for lookups |
| Current stage floor | Live `MIAGameInstance.GetStageFloorNo()` | The game’s stage-floor result |
| Map metadata | `GetMIAMapInfomation(ID, SubId)` | Struct fields include Floor, Name, Depth, and PointDepth |
| Map-change point depth | `GetMapPointDepth(CurMapID, NextMapID, NextSubID)` | A value tied to a specific map transition |
| HUD display conversion | `MIAUIFunctionLibrary.CalcDepthMeter(InDepth, Analog, Remaining)` | Converts supplied depth; it is not a current-depth getter |

The existing BalloonLetters depth reader uses the live game instance’s `GetStageFloorNo` and accepts the supported Abyss layers 1–5. It treats an unknown/unsupported result as unavailable. That is a constraint of this mod’s current coverage, not a general enumeration of every return value the game might use.

For lore selection, capture the current layer at successful pickup, choose an entry for that layer or the next supported layer, and confirm the area is still current before showing it. A letter’s “sent from” depth is authored story data; label it separately from the player’s current layer.

Do not interpret world Z, map ID, or a guessed `SubId` as an exact current depth in meters. The dump supplies a `Depth` field but not the full relationship between HUD depth, map offsets, and character movement.

## JSON is outside this native reference

The existing BalloonLetters mod reads its lore packs through its Lua-side modules. This bare native SDK does not add a general Blueprint JSON loader. You can design a mod-owned bridge that passes already selected text/layer values into a widget, or implement a separate data-loading approach in your working project. The guides do not assume that a JSON node is present just because the SDK’s game data structs exist.
