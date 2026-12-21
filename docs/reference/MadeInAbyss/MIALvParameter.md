# FMIALvParameter

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups lv parameter fields including defensive, life into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIALvParameter">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIALvParameter : public FTableRowBase
```

## Inheritance and interfaces

- `FTableRowBase` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Life


<!-- auto-summary:fields:Life -->

> **Summary.** Numeric value for life.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Life;
```

### Offensive


<!-- auto-summary:fields:Offensive -->

> **Summary.** Numeric value for offensive.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Offensive;
```

### Defensive


<!-- auto-summary:fields:Defensive -->

> **Summary.** Numeric value for defensive.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Defensive;
```

### NextExpPoint


<!-- auto-summary:fields:NextExpPoint -->

> **Summary.** Numeric value for next exp point.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 NextExpPoint;
```

### SkillPoint


<!-- auto-summary:fields:SkillPoint -->

> **Summary.** Numeric value for skill point.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 SkillPoint;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAAISupporterBase](MIAAISupporterBase.md) | property | `Parameter` |
| [UMIACharacterStatus](MIACharacterStatus.md) | property | `Parameter` |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | returns | [GetLvParameter](MIADatabaseFunctionLibrary.md#fn-getlvparameter) |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | returns | [GetSupporterLvParameter](MIADatabaseFunctionLibrary.md#fn-getsupporterlvparameter) |
