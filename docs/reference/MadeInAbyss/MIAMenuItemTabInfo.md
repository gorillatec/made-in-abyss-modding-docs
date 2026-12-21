# FMIAMenuItemTabInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups menu item tab information fields including curosor, items into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAMenuItemTabInfo">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIAMenuItemTabInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Kind


<!-- auto-summary:fields:Kind -->

> **Summary.** Category or mode used for kind.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMenuItemTabKind Kind;
```

Connected types: [EMenuItemTabKind](EMenuItemTabKind.md).

### SubKind


<!-- auto-summary:fields:SubKind -->

> **Summary.** Numeric value for sub kind.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 SubKind;
```

### Curosor


<!-- auto-summary:fields:Curosor -->

> **Summary.** Reference to the curosor object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBoxCursor* Curosor;
```

Connected types: [UBoxCursor](BoxCursor.md).

### Items


<!-- auto-summary:fields:Items -->

> **Summary.** Collection of items values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAMenuItemInfo> Items;
```

Connected types: [FMIAMenuItemInfo](MIAMenuItemInfo.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIAEvacuateItemList](MIAEvacuateItemList.md) | property | `TabInfos` |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [ExtractMenuTabKinds / Tabs](MIAMenuItemListInfomation.md#fn-extractmenutabkinds) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input reference (UPARAM Ref) | [ChangeTabInfo / Tab](MIAMenuItemListInfomation.md#fn-changetabinfo) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input reference (UPARAM Ref) | [UpdateCursor / Tab](MIAMenuItemListInfomation.md#fn-updatecursor) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | returns | [CreateMenuTabInfos](MIAMenuItemListInfomation.md#fn-createmenutabinfos) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | returns | [CreateShopTabInfo](MIAMenuItemListInfomation.md#fn-createshoptabinfo) |
