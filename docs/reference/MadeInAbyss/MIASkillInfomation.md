# FMIASkillInfomation

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups skill infomation fields including category, effect identifier into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASkillInfomation">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIASkillInfomation : public FTableRowBase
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

### Category


<!-- auto-summary:fields:Category -->

> **Summary.** Category or mode used for category.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
ESkillCategory Category;
```

Connected types: [ESkillCategory](ESkillCategory.md).

### SubCategory


<!-- auto-summary:fields:SubCategory -->

> **Summary.** Category or mode used for sub category.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
ESkillSubCategory SubCategory;
```

Connected types: [ESkillSubCategory](ESkillSubCategory.md).

### NeedWhistle


<!-- auto-summary:fields:NeedWhistle -->

> **Summary.** Category or mode used for need whistle.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EWhistleRank NeedWhistle;
```

Connected types: [EWhistleRank](EWhistleRank.md).

### NeedPoint


<!-- auto-summary:fields:NeedPoint -->

> **Summary.** Numeric value for need point.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 NeedPoint;
```

### EffectId


<!-- auto-summary:fields:EffectId -->

> **Summary.** Identifier for effect.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 EffectId;
```

### EffectValue


<!-- auto-summary:fields:EffectValue -->

> **Summary.** Numeric value for effect value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float EffectValue;
```

### ReleaseConditionSkills


<!-- auto-summary:fields:ReleaseConditionSkills -->

> **Summary.** Collection of release condition skills values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<int32> ReleaseConditionSkills;
```

### Explanation


<!-- auto-summary:fields:Explanation -->

> **Summary.** Text used for explanation.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText Explanation;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | returns | [GetMIASkillInfo](MIADatabaseFunctionLibrary.md#fn-getmiaskillinfo) |
