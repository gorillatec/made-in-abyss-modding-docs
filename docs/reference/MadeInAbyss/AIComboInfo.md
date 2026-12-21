# FAIComboInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured aicombo info data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.AIComboInfo">Open this type in the interactive class reference</a>

```cpp
struct FAIComboInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### ComboCount


<!-- auto-summary:fields:ComboCount -->

> **Summary.** Number of combo.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ComboCount;
```

### bNeedCharge


<!-- auto-summary:fields:bNeedCharge -->

> **Summary.** Boolean flag for need charge.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bNeedCharge;
```

### ComboTarget


<!-- auto-summary:fields:ComboTarget -->

> **Summary.** Reference to the combo target object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TWeakObjectPtr<AActor> ComboTarget;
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

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAAICharacterBase](MIAAICharacterBase.md) | property | `ComboInfo` |
