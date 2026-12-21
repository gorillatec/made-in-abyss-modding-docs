# FMIAEvacuateItemList

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups evacuate item list fields including tab index, tab indices into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAEvacuateItemList">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIAEvacuateItemList
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### TabIndex


<!-- auto-summary:fields:TabIndex -->

> **Summary.** Position of tab in its collection.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 TabIndex;
```

### TabInfos


<!-- auto-summary:fields:TabInfos -->

> **Summary.** Collection of tab infos values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAMenuItemTabInfo> TabInfos;
```

Connected types: [FMIAMenuItemTabInfo](MIAMenuItemTabInfo.md).

### TabIndices


<!-- auto-summary:fields:TabIndices -->

> **Summary.** Collection of tab indices values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<int32> TabIndices;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAMenuFunctionLibrary](MIAMenuFunctionLibrary.md) | Input reference (UPARAM Ref) | [InitEvacuateInfo / Info](MIAMenuFunctionLibrary.md#fn-initevacuateinfo) |
