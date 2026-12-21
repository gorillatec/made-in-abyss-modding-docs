# FMIADamageType

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured damage type data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIADamageType">Open this type in the interactive class reference</a>

```cpp
struct FMIADamageType
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### bDoT


<!-- auto-summary:fields:bDoT -->

> **Summary.** Boolean flag for do t.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bDoT: 1;
```

### bCurse


<!-- auto-summary:fields:bCurse -->

> **Summary.** Boolean flag for curse.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bCurse: 1;
```

### bFatigue


<!-- auto-summary:fields:bFatigue -->

> **Summary.** Boolean flag for fatigue.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bFatigue: 1;
```

### bArmInjury


<!-- auto-summary:fields:bArmInjury -->

> **Summary.** Boolean flag for arm injury.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bArmInjury: 1;
```

### bFootInjury


<!-- auto-summary:fields:bFootInjury -->

> **Summary.** Boolean flag for foot injury.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bFootInjury: 1;
```

### bBluePoison


<!-- auto-summary:fields:bBluePoison -->

> **Summary.** Boolean flag for blue poison.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bBluePoison: 1;
```

### bRedPoison


<!-- auto-summary:fields:bRedPoison -->

> **Summary.** Boolean flag for red poison.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bRedPoison: 1;
```

### bTamaPoison


<!-- auto-summary:fields:bTamaPoison -->

> **Summary.** Boolean flag for tama poison.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bTamaPoison: 1;
```

### bNumbness


<!-- auto-summary:fields:bNumbness -->

> **Summary.** Boolean flag for numbness.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bNumbness: 1;
```

### bFall


<!-- auto-summary:fields:bFall -->

> **Summary.** Boolean flag for fall.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bFall: 1;
```

### bPhysiology


<!-- auto-summary:fields:bPhysiology -->

> **Summary.** Boolean flag for physiology.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bPhysiology: 1;
```

### bWeak


<!-- auto-summary:fields:bWeak -->

> **Summary.** Boolean flag for weak.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bWeak: 1;
```

### bCritical


<!-- auto-summary:fields:bCritical -->

> **Summary.** Boolean flag for critical.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bCritical: 1;
```

### bQTE


<!-- auto-summary:fields:bQTE -->

> **Summary.** Boolean flag for Quick Time Event.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bQTE: 1;
```

### bOzenCatchPC


<!-- auto-summary:fields:bOzenCatchPC -->

> **Summary.** Boolean flag for ozen catch pc.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bOzenCatchPC: 1;
```

### bOzenThrewPC


<!-- auto-summary:fields:bOzenThrewPC -->

> **Summary.** Boolean flag for ozen threw pc.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bOzenThrewPC: 1;
```

### DamageValue


<!-- auto-summary:fields:DamageValue -->

> **Summary.** Numeric value for damage value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DamageValue;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIADamageCauser](MIADamageCauser.md) | property | `DamageType` |
| [UMIABattleFunctionLibrary](MIABattleFunctionLibrary.md) | returns | [GetDamageTypeFromAttackResult](MIABattleFunctionLibrary.md#fn-getdamagetypefromattackresult) |
