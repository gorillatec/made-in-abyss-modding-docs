# FMIAItemRingMenuInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

```cpp
struct MADEINABYSS_API FMIAItemRingMenuInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### FirstIndex

Header line 11 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 FirstIndex;
```

### WeaponIndex

Header line 14 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 WeaponIndex;
```

### OthersIndex

Header line 17 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 OthersIndex;
```

### RingItems

Header line 20 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIARingItemInfo> RingItems;
```

Connected types: [FMIARingItemInfo](MIARingItemInfo.md).

### Bullets

Header line 23 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAItem> Bullets;
```

Connected types: [FMIAItem](MIAItem.md).

### Arrows

Header line 26 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAItem> Arrows;
```

Connected types: [FMIAItem](MIAItem.md).

### Baits

Header line 29 · C++ `public` · read/write in Blueprint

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
