# FMIAMonsterInfomation

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured monster infomation data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAMonsterInfomation">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIAMonsterInfomation : public FTableRowBase
```

## Inheritance and interfaces

- `FTableRowBase` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### ID


<!-- auto-summary:fields:ID -->

> **Summary.** Identifier for the associated record.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ID;
```

### Name


<!-- auto-summary:fields:Name -->

> **Summary.** Text used for name.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText Name;
```

### Rank


<!-- auto-summary:fields:Rank -->

> **Summary.** Category or mode used for rank.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMonsterRank Rank;
```

Connected types: [EMonsterRank](EMonsterRank.md).

### PhysicalStrength


<!-- auto-summary:fields:PhysicalStrength -->

> **Summary.** Numeric value for physical strength.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float PhysicalStrength;
```

### DefensePower


<!-- auto-summary:fields:DefensePower -->

> **Summary.** Numeric value for defense power.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DefensePower;
```

### AttackInfomations


<!-- auto-summary:fields:AttackInfomations -->

> **Summary.** Collection of attack infomations values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
TArray<FMIAMonsterAttackInfomation> AttackInfomations;
```

Connected types: [FMIAMonsterAttackInfomation](MIAMonsterAttackInfomation.md).

### ResistantAbnormalStates


<!-- auto-summary:fields:ResistantAbnormalStates -->

> **Summary.** Collection of resistant abnormal states values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
TArray<float> ResistantAbnormalStates;
```

### AbnormalStateEffectTimes


<!-- auto-summary:fields:AbnormalStateEffectTimes -->

> **Summary.** Collection of abnormal state effect times values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
TArray<float> AbnormalStateEffectTimes;
```

### WeaknessMagnifications


<!-- auto-summary:fields:WeaknessMagnifications -->

> **Summary.** Collection of weakness magnifications values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
TArray<float> WeaknessMagnifications;
```

### Materials


<!-- auto-summary:fields:Materials -->

> **Summary.** Collection of materials values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
TArray<int32> Materials;
```

### MaterialDropRates


<!-- auto-summary:fields:MaterialDropRates -->

> **Summary.** Collection of material drop rates values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
TArray<int32> MaterialDropRates;
```

### BambooShootTime


<!-- auto-summary:fields:BambooShootTime -->

> **Summary.** Timing value for bamboo shoot time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 BambooShootTime;
```

### DamageSmall


<!-- auto-summary:fields:DamageSmall -->

> **Summary.** Numeric value for damage small.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DamageSmall;
```

### DamageMedium


<!-- auto-summary:fields:DamageMedium -->

> **Summary.** Numeric value for damage medium.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DamageMedium;
```

### AgentSize


<!-- auto-summary:fields:AgentSize -->

> **Summary.** Number or size of agent size.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 AgentSize;
```

### SpawnSize


<!-- auto-summary:fields:SpawnSize -->

> **Summary.** Number or size of spawn size.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SpawnSize;
```

### DismantlingWaiting


<!-- auto-summary:fields:DismantlingWaiting -->

> **Summary.** Collection of dismantling waiting values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
TArray<int32> DismantlingWaiting;
```

### ExperiencePoint


<!-- auto-summary:fields:ExperiencePoint -->

> **Summary.** Numeric value for experience point.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ExperiencePoint;
```

### AdjustmentExperiencePoint


<!-- auto-summary:fields:AdjustmentExperiencePoint -->

> **Summary.** Numeric value for adjustment experience point.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 AdjustmentExperiencePoint;
```

### DegreeOfRisk


<!-- auto-summary:fields:DegreeOfRisk -->

> **Summary.** Numeric value for degree of risk.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 DegreeOfRisk;
```

### CollectIndex


<!-- auto-summary:fields:CollectIndex -->

> **Summary.** Position of collect in its collection.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 CollectIndex;
```

### HabitatFloor


<!-- auto-summary:fields:HabitatFloor -->

> **Summary.** Collection of habitat floor values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<int32> HabitatFloor;
```

### Habitat


<!-- auto-summary:fields:Habitat -->

> **Summary.** Collection of habitat values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<int32> Habitat;
```

### AnalysisTime


<!-- auto-summary:fields:AnalysisTime -->

> **Summary.** Timing value for analysis time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AnalysisTime;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | returns | [GetMIAMonsterInfomation](MIADatabaseFunctionLibrary.md#fn-getmiamonsterinfomation) |
