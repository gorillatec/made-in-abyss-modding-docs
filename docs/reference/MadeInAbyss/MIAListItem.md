# FMIAListItem

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups list item fields including index, item into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAListItem">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIAListItem
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Site


<!-- auto-summary:fields:Site -->

> **Summary.** Category or mode used for site.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EStorageSite Site;
```

Connected types: [EStorageSite](EStorageSite.md).

### Index


<!-- auto-summary:fields:Index -->

> **Summary.** Position of the selected entry in its collection.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Index;
```

### Item


<!-- auto-summary:fields:Item -->

> **Summary.** Stored item value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAItem Item;
```

Connected types: [FMIAItem](MIAItem.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerBase](MIAPlayerBase.md) | returns | [GetItemListOfKind](MIAPlayerBase.md#fn-getitemlistofkind) |
| [UMIAAssistListWidget](MIAAssistListWidget.md) | Input | [DisplayAssistList / InMainItems](MIAAssistListWidget.md#fn-displayassistlist) |
| [UMIAAssistListWidget](MIAAssistListWidget.md) | Input | [DisplayAssistList / InSubItems](MIAAssistListWidget.md#fn-displayassistlist) |
| [UMIAAssistListWidget](MIAAssistListWidget.md) | property | `MainItems` |
| [UMIAAssistListWidget](MIAAssistListWidget.md) | property | `SubItems` |
| [UMIAAssistListWidget](MIAAssistListWidget.md) | returns | [GetListItem](MIAAssistListWidget.md#fn-getlistitem) |
| [UMIAAssistListWidget](MIAAssistListWidget.md) | returns | [GetSelectMainItem](MIAAssistListWidget.md#fn-getselectmainitem) |
| [UMIAAssistListWidget](MIAAssistListWidget.md) | returns | [GetSelectSubItem](MIAAssistListWidget.md#fn-getselectsubitem) |
| [UMIABagInterface](MIABagInterface.md) | returns | [GetItemListOfKind](MIABagInterface.md#fn-getitemlistofkind) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [GetTradeItemMax / ListItem](MIAMenuItemListInfomation.md#fn-gettradeitemmax) |
