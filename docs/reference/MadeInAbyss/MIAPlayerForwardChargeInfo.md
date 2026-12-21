# FMIAPlayerForwardChargeInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured player forward charge info data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAPlayerForwardChargeInfo">Open this type in the interactive class reference</a>

```cpp
struct FMIAPlayerForwardChargeInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### bValid


<!-- auto-summary:fields:bValid -->

> **Summary.** Boolean flag for valid.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bValid;
```

### bNeedCharge


<!-- auto-summary:fields:bNeedCharge -->

> **Summary.** Boolean flag for need charge.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bNeedCharge;
```

### bIsInAttackRange


<!-- auto-summary:fields:bIsInAttackRange -->

> **Summary.** Indicates whether the object is marked in attack range.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsInAttackRange;
```

### Distance


<!-- auto-summary:fields:Distance -->

> **Summary.** Spatial limit or size for distance.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Distance;
```

### TargetLoc


<!-- auto-summary:fields:TargetLoc -->

> **Summary.** Vector value for target loc.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector TargetLoc;
```

### ModTargetLoc


<!-- auto-summary:fields:ModTargetLoc -->

> **Summary.** Vector value for mod target loc.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector ModTargetLoc;
```

### EnemyLoc


<!-- auto-summary:fields:EnemyLoc -->

> **Summary.** Vector value for enemy loc.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector EnemyLoc;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGA_PlayerBase](MIAGA_PlayerBase.md) | returns | [CheckForwardChargeToTarget](MIAGA_PlayerBase.md#fn-checkforwardchargetotarget) |
| [UMIAGA_Player_Combo](MIAGA_Player_Combo.md) | property | `ChargeInfo` |
