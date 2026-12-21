# FMIASkillManager

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured skill manager data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASkillManager">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIASkillManager
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### OnReleasedSkillDelegate


<!-- auto-summary:fields:OnReleasedSkillDelegate -->

> **Summary.** Callback invoked when released skill delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASkillChangedDelegate OnReleasedSkillDelegate;
```

Connected types: [FMIASkillChangedDelegate](MIASkillChangedDelegateDelegate.md).

### OnRemovedSkillDelegate


<!-- auto-summary:fields:OnRemovedSkillDelegate -->

> **Summary.** Callback invoked when removed skill delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASkillChangedDelegate OnRemovedSkillDelegate;
```

Connected types: [FMIASkillChangedDelegate](MIASkillChangedDelegateDelegate.md).

### ReleaseFlags


<!-- auto-summary:fields:ReleaseFlags -->

> **Summary.** Collection of release flags values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
TArray<uint8> ReleaseFlags;
```

### SkillPoint


<!-- auto-summary:fields:SkillPoint -->

> **Summary.** Numeric value for skill point.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 SkillPoint;
```

### ExplorerLv


<!-- auto-summary:fields:ExplorerLv -->

> **Summary.** Numeric value for explorer lv.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ExplorerLv;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIACharacterAttribute](MIACharacterAttribute.md) | property | `SkillManager` |
