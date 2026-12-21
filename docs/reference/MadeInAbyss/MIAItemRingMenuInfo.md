# FMIAItemRingMenuInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups item ring menu information fields including arrows, baits into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAItemRingMenuInfo">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIAItemRingMenuInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### FirstIndex


<!-- auto-summary:fields:FirstIndex -->

> **Summary.** Position of first in its collection.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 FirstIndex;
```

### WeaponIndex


<!-- auto-summary:fields:WeaponIndex -->

> **Summary.** Position of weapon in its collection.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 WeaponIndex;
```

### OthersIndex


<!-- auto-summary:fields:OthersIndex -->

> **Summary.** Position of others in its collection.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 OthersIndex;
```

### RingItems


<!-- auto-summary:fields:RingItems -->

> **Summary.** Collection of ring items values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIARingItemInfo> RingItems;
```

Connected types: [FMIARingItemInfo](MIARingItemInfo.md).

### Bullets


<!-- auto-summary:fields:Bullets -->

> **Summary.** Collection of bullets values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAItem> Bullets;
```

Connected types: [FMIAItem](MIAItem.md).

### Arrows


<!-- auto-summary:fields:Arrows -->

> **Summary.** Collection of arrows values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAItem> Arrows;
```

Connected types: [FMIAItem](MIAItem.md).

### Baits


<!-- auto-summary:fields:Baits -->

> **Summary.** Collection of baits values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAItem> Baits;
```

Connected types: [FMIAItem](MIAItem.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIACharacterStatus](MIACharacterStatus.md) | returns | [GetItemRingMenuInfo](MIACharacterStatus.md#fn-getitemringmenuinfo) |
| [UMIAMenuFunctionLibrary](MIAMenuFunctionLibrary.md) | Input | [ItemRingListShowControl / MenuInfo](MIAMenuFunctionLibrary.md#fn-itemringlistshowcontrol) |
| [UMIAStatusFunctionLibrary](MIAStatusFunctionLibrary.md) | returns | [GetRingMenuInfo](MIAStatusFunctionLibrary.md#fn-getringmenuinfo) |
