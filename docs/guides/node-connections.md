# Read a node before wiring it

[Docs home](../README.md) · [Object map](object-map.md) · [Function search](../reference/functions/README.md)

For each function, answer three questions: **Who owns it? What values does it need? What happens after it finishes?**

## Five kinds of connection

| Kind | Meaning | SDK example |
| --- | --- | --- |
| Static helper | Call through a function-library node; no instance of the library is needed | [LibLevel.GetMapIdByName](../reference/MadeInAbyss/LibLevel.md#fn-getmapidbyname) |
| Instance function | Target must be a live object of the declaring class or a child class | [MIAPlayerBase.GetHasItemIdNum](../reference/MadeInAbyss/MIAPlayerBase.md#fn-gethasitemidnum) |
| Struct data | Return value can be broken into fields; it is not an actor | [MIADatabaseFunctionLibrary.GetMIAItemInfomation](../reference/MadeInAbyss/MIADatabaseFunctionLibrary.md#fn-getmiaiteminfomation) |
| Implementable event | Behavior comes from an override in a Blueprint | [MIAEventWidget.OpenMessage](../reference/MadeInAbyss/MIAEventWidget.md#fn-openmessage) |
| Delegate | Bind a matching callback to a particular object’s dispatcher | [MIAPlayerController.OnPossessedDelegate](../reference/MadeInAbyss/MIAPlayerController.md) |

## White wires versus value wires

White execution wires determine when callable nodes run. Colored value wires carry objects, numbers, text, enums, structs, and containers. A pure node is evaluated as its result is needed; it does not have the same execution scheduling pins as an ordinary callable node.

`GetMapIdByName` has `BlueprintCallable` and **does not have `BlueprintPure`** in this SDK. Even though it sounds like a getter, connect its execution pins. `GetStageFloorNo` on the game instance is declared pure.

An object returned by `GetPlayerController` is an instance. A class selected in `Create Widget` is a type used to construct an instance. A `TSoftClassPtr<AActor>` is a soft reference to a class asset, which may need loading; it is not an already spawned actor.

## One signature, translated into pins

```cpp
static void GetPlayerStatusInfo(
    const UObject* WorldContextObject,
    const ECharaStatusKind Kind,
    const bool bAbyss,
    float& Value,
    float& Max,
    float& Rate);
```

This is declared by [UMIAStatusFunctionLibrary](../reference/MadeInAbyss/MIAStatusFunctionLibrary.md#fn-getplayerstatusinfo).

| Pin | Wire it from / to |
| --- | --- |
| Execution input | Your update event |
| `WorldContextObject` | An object in the active gameplay world; often supplied implicitly by the graph |
| `Kind` | A value from the actual `ECharaStatusKind` enum |
| `bAbyss` | The correct game-mode context established by your caller; the dump does not document a universal default |
| `Value`, `Max`, `Rate` | Outputs to your display or subsequent calculations |
| Execution output | The next action that consumes those results |

`void` means there is no C++ return value; it does not mean there are no outputs. Non-const reference parameters normally become output pins. `UPARAM(Ref)` is the important exception in this dump: for example, `SetAppearanceValue` takes an input reference to a mutable appearance struct.

## Target versus World Context

**Target** selects the instance receiving an instance method call. For `GetHealth`, that is a character. For `OpenMessage`, it is a widget.

**World Context** lets a static helper resolve the current world. A `ModActor`, player controller, or widget associated with that world can provide context. It does not turn the context object into the function owner.

An Actor or Widget graph generally provides world context automatically. A plain UObject or a custom utility graph may not. Consult the exact metadata on the reference page if the pin is hidden or the node is unavailable.

## Return structs connect families of functions

```mermaid
%%{init: {"themeVariables": {"fontSize": "18px"}, "flowchart": {"useMaxWidth": false, "htmlLabels": true, "nodeSpacing": 24, "rankSpacing": 38}}}%%
flowchart TD
    ID[Known item ID] --> INFO[GetMIAItemInfomation]
    INFO --> ROW[FMIAItemInfomation]
    ROW --> BREAK[Break struct]
    BREAK --> NAME[Name and Explanation to text]
    ID --> MAKE[MakeMIAItem with Num and Work]
    MAKE --> ITEM[FMIAItem]
    ITEM --> RECOVERY[GetItemRecoveryInfo]
```

`FMIAItemInfomation` describes an item’s database row. `FMIAItem` represents the `ID`, `Num`, and `Work` values passed around by inventory-related functions. Neither is the item actor lying on the ground. Those meanings come from the declared fields and the functions accepting them; see [Items and depth](items-and-depth.md).

## Search without fighting the context menu

1. Find the function in the [index](../reference/functions/README.md) and identify its owner.
2. If it is an instance function, obtain that object and drag from its typed reference pin.
3. Search the exact name or its spaced form in Unreal. Keep the owner in mind when several nodes share the same name.
4. Read the `UFUNCTION` line if it still does not appear. A reflected function without Blueprint-callable exposure is not automatically a graph node. Some functions are internal helpers or events to override.
5. Follow parent links for inherited functions. `MIAPlayerBase` ultimately inherits `MIACharacterBase.GetHealth`; it is not redeclared on the player page.

Original spellings such as `GetLevelNmae`, `GetMIAItemInfomation`, and the enum entry `Succsess` are preserved intentionally. Search those spellings rather than correcting their native names.
