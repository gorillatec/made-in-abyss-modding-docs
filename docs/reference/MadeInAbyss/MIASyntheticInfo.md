# FMIASyntheticInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

```cpp
struct MADEINABYSS_API FMIASyntheticInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### ResultItemId

Header line 10 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ResultItemId;
```

### SyntheticId

Header line 13 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 SyntheticId;
```

### Materials

Header line 16 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAItem> Materials;
```

Connected types: [FMIAItem](MIAItem.md).

### bMultiple

Header line 19 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bMultiple;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAMenuFunctionLibrary](MIAMenuFunctionLibrary.md) | Input reference (UPARAM Ref) | [InitSynthesizeInfo / Info](MIAMenuFunctionLibrary.md#fn-initsynthesizeinfo) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [GetSynthesizeBackpackWeight / Info](MIAMenuItemListInfomation.md#fn-getsynthesizebackpackweight) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [SynthesizeItem / Info](MIAMenuItemListInfomation.md#fn-synthesizeitem) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | returns | [MakeSyntheticInfo](MIAMenuItemListInfomation.md#fn-makesyntheticinfo) |
