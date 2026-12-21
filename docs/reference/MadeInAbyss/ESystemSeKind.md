# ESystemSeKind

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines e system se kind choices such as ok, cancel, cursor move.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.ESystemSeKind">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class ESystemSeKind : uint8 {
    OK,
    CANCEL,
    CURSOR_MOVE,
    ERROR,
    WINDOW_IN,
    WINDOW_OUT,
    BINOCULARS,
    ITEM_CHANGE,
    QTE_SUCCESS,
    QTE_FAILURE,
    START,
    POPUP_IN,
    TAB_CHANGE,
    MESSAGE,
    GET_WINDOW,
    SKILL_OPEN,
    OK_LONG_PUSH,
    OK_LONG,
    RING_OPEN,
    RING_CLOSE,
    RING_ICON,
    RING_BULLET,
    LOG_OPEN,
    LOG_CLOSE,
    QUEST_CLEAR,
    PROGRESS_BAR,
    MINING_BAD,
    MINING_GOOD,
    MINING_EXCELLENT,
    MINING_SUCCESS,
    SYNTHETIC,
    QUEST_START,
    CURSE_ACTIVATION,
    CURSE_1ST_STEP,
    GET_NORMAL_ITEM,
    GET_RARE_ITEM,
    MAP_SELECT,
    MAP_STAMP,
    MAP_ZOOM_OUT,
    MAP_ZOOM_IN,
    MONOCLE_ZOOM,
    ANALYSIS_LOOP,
    ANALYSIS_FIN,
    SHOP_TRADE,
    COOKING_CUT,
    COOKING_FLY,
    COOKING_BOIL,
    CRAFT,
    FASTTRAVEL,
    LEVELUP,
    WIN_POPUP,
    AREA_SHOW,
    BOX_OPEN,
    BOX_CLOSE,
    RESERVE_4,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [ULibSound](LibSound.md) | Input | [PlaySystemSe / Kind](LibSound.md#fn-playsystemse) |
