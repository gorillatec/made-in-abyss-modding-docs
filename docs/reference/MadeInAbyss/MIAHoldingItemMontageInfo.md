# FMIAHoldingItemMontageInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups holding item montage information fields including climb wall, normal into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAHoldingItemMontageInfo">Open this type in the interactive class reference</a>

```cpp
struct FMIAHoldingItemMontageInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Normal


<!-- auto-summary:fields:Normal -->

> **Summary.** Stored normal value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAHoldingItemMontageIndividualInfo Normal;
```

Connected types: [FMIAHoldingItemMontageIndividualInfo](MIAHoldingItemMontageIndividualInfo.md).

### ClimbWall


<!-- auto-summary:fields:ClimbWall -->

> **Summary.** Stored climb wall value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAHoldingItemMontageIndividualInfo ClimbWall;
```

Connected types: [FMIAHoldingItemMontageIndividualInfo](MIAHoldingItemMontageIndividualInfo.md).

### Rope


<!-- auto-summary:fields:Rope -->

> **Summary.** Stored rope value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAHoldingItemMontageIndividualInfo Rope;
```

Connected types: [FMIAHoldingItemMontageIndividualInfo](MIAHoldingItemMontageIndividualInfo.md).

### RopeAir


<!-- auto-summary:fields:RopeAir -->

> **Summary.** Stored rope air value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAHoldingItemMontageIndividualInfo RopeAir;
```

Connected types: [FMIAHoldingItemMontageIndividualInfo](MIAHoldingItemMontageIndividualInfo.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAHoldingItemMontageInfoSet](MIAHoldingItemMontageInfoSet.md) | property | `Infos` |
