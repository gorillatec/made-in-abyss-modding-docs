# FMIAMonsterCollectInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups monster collect information fields including encounter, feature step into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAMonsterCollectInfo">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIAMonsterCollectInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Encounter


<!-- auto-summary:fields:Encounter -->

> **Summary.** Boolean value for encounter.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool Encounter;
```

### Infomation


<!-- auto-summary:fields:Infomation -->

> **Summary.** Numeric value for infomation.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 Infomation;
```

### HabitatFloor


<!-- auto-summary:fields:HabitatFloor -->

> **Summary.** Numeric value for habitat floor.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 HabitatFloor;
```

### Habitat


<!-- auto-summary:fields:Habitat -->

> **Summary.** Numeric value for habitat.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Habitat;
```

### Weakness


<!-- auto-summary:fields:Weakness -->

> **Summary.** Numeric value for weakness.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 Weakness;
```

### FeatureStep


<!-- auto-summary:fields:FeatureStep -->

> **Summary.** Numeric value for feature step.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 FeatureStep;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAFlagManagerSubsystem](MIAFlagManagerSubsystem.md) | property | `MonsterCollectInfos` |
| [UMIAFlagManagerSubsystem](MIAFlagManagerSubsystem.md) | returns | [GetMonsterCollectInfo](MIAFlagManagerSubsystem.md#fn-getmonstercollectinfo) |
