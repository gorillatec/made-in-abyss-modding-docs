# FMIAUseItemInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured use item info data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAUseItemInfo">Open this type in the interactive class reference</a>

```cpp
struct FMIAUseItemInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### NormalMontage


<!-- auto-summary:fields:NormalMontage -->

> **Summary.** Reference to the normal montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* NormalMontage;
```

### ClimbWallMontage


<!-- auto-summary:fields:ClimbWallMontage -->

> **Summary.** Reference to the climb wall montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* ClimbWallMontage;
```

### RopingMontage


<!-- auto-summary:fields:RopingMontage -->

> **Summary.** Reference to the roping montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* RopingMontage;
```

### RopingAirMontage


<!-- auto-summary:fields:RopingAirMontage -->

> **Summary.** Reference to the roping air montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* RopingAirMontage;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAUseItemInfoSet](MIAUseItemInfoSet.md) | property | `Infos` |
