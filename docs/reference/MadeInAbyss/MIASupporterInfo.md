# FMIASupporterInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups supporter information fields including adjust defensive, adjust life into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASupporterInfo">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIASupporterInfo : public FTableRowBase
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

### CharaID


<!-- auto-summary:fields:CharaID -->

> **Summary.** Identifier for chara.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 CharaID;
```

### Gender


<!-- auto-summary:fields:Gender -->

> **Summary.** Category or mode used for gender.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EGender Gender;
```

Connected types: [EGender](EGender.md).

### Whistle


<!-- auto-summary:fields:Whistle -->

> **Summary.** Category or mode used for whistle.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
EWhistleRank Whistle;
```

Connected types: [EWhistleRank](EWhistleRank.md).

### ExplorerLevel


<!-- auto-summary:fields:ExplorerLevel -->

> **Summary.** Numeric value for explorer level.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
int32 ExplorerLevel;
```

### WeaponInfo


<!-- auto-summary:fields:WeaponInfo -->

> **Summary.** Stored weapon information value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
FMIASupporterWeaponInfo WeaponInfo;
```

Connected types: [FMIASupporterWeaponInfo](MIASupporterWeaponInfo.md).

### AdjustLife


<!-- auto-summary:fields:AdjustLife -->

> **Summary.** Numeric value for adjust life.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AdjustLife;
```

### AdjustOffensive


<!-- auto-summary:fields:AdjustOffensive -->

> **Summary.** Numeric value for adjust offensive.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AdjustOffensive;
```

### AdjustDefensive


<!-- auto-summary:fields:AdjustDefensive -->

> **Summary.** Numeric value for adjust defensive.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AdjustDefensive;
```

### Agility


<!-- auto-summary:fields:Agility -->

> **Summary.** Numeric value for agility.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Agility;
```

### AttackTimer


<!-- auto-summary:fields:AttackTimer -->

> **Summary.** Collection of attack timer values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
TArray<int32> AttackTimer;
```

### EnemyAttackWaitRate


<!-- auto-summary:fields:EnemyAttackWaitRate -->

> **Summary.** Rate or multiplier for enemy attack wait rate.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 EnemyAttackWaitRate;
```

### AvoidancePriority


<!-- auto-summary:fields:AvoidancePriority -->

> **Summary.** Numeric value for avoidance priority.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 AvoidancePriority;
```

### ComboInfo


<!-- auto-summary:fields:ComboInfo -->

> **Summary.** Collection of combo information values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
TArray<FMIASupporterComboAttackInfo> ComboInfo;
```

Connected types: [FMIASupporterComboAttackInfo](MIASupporterComboAttackInfo.md).

### Fires


<!-- auto-summary:fields:Fires -->

> **Summary.** Numeric value for fires.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Fires;
```

### BlurRadius


<!-- auto-summary:fields:BlurRadius -->

> **Summary.** Spatial limit or size for blur radius.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float BlurRadius;
```

### bWeaknessAim


<!-- auto-summary:fields:bWeaknessAim -->

> **Summary.** Boolean flag for weakness aim.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bWeaknessAim;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | returns | [GetMIASupporterInfo](MIADatabaseFunctionLibrary.md#fn-getmiasupporterinfo) |
