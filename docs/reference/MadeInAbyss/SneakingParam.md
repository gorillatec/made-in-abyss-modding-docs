# FSneakingParam

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups sneaking param fields including b crouching, biological caste into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.SneakingParam">Open this type in the interactive class reference</a>

```cpp
struct FSneakingParam
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### bSmokeCandle


<!-- auto-summary:fields:bSmokeCandle -->

> **Summary.** Boolean flag for smoke candle.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bSmokeCandle;
```

### bCrouching


<!-- auto-summary:fields:bCrouching -->

> **Summary.** Boolean flag for crouching.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bCrouching;
```

### bStopByFood


<!-- auto-summary:fields:bStopByFood -->

> **Summary.** Boolean flag for stop by food.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bStopByFood;
```

### bStopByLight


<!-- auto-summary:fields:bStopByLight -->

> **Summary.** Boolean flag for stop by light.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bStopByLight;
```

### CrouchingInvalidRadius


<!-- auto-summary:fields:CrouchingInvalidRadius -->

> **Summary.** Spatial limit or size for crouching invalid radius.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CrouchingInvalidRadius;
```

### CrouchingInvalidOffset


<!-- auto-summary:fields:CrouchingInvalidOffset -->

> **Summary.** Spatial value for crouching invalid offset.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CrouchingInvalidOffset;
```

### FoodSensingDistance


<!-- auto-summary:fields:FoodSensingDistance -->

> **Summary.** Spatial limit or size for food sensing distance.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float FoodSensingDistance;
```

### FoodTerritoryOffset


<!-- auto-summary:fields:FoodTerritoryOffset -->

> **Summary.** Spatial value for food territory offset.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float FoodTerritoryOffset;
```

### ObsessedCount


<!-- auto-summary:fields:ObsessedCount -->

> **Summary.** Number of obsessed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ObsessedCount;
```

### BiologicalCaste


<!-- auto-summary:fields:BiologicalCaste -->

> **Summary.** Numeric value for biological caste.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 BiologicalCaste;
```

### LostSightTime


<!-- auto-summary:fields:LostSightTime -->

> **Summary.** Timing value for lost sight time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LostSightTime;
```

### FoodIgnoringTime


<!-- auto-summary:fields:FoodIgnoringTime -->

> **Summary.** Timing value for food ignoring time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float FoodIgnoringTime;
```

### bShowSneakingMark


<!-- auto-summary:fields:bShowSneakingMark -->

> **Summary.** Boolean flag for show sneaking mark.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bShowSneakingMark;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAEnemyBase](MIAEnemyBase.md) | property | `SneakingParam` |
