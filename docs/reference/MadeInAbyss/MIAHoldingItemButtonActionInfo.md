# FMIAHoldingItemButtonActionInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured holding item button action info data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAHoldingItemButtonActionInfo">Open this type in the interactive class reference</a>

```cpp
struct FMIAHoldingItemButtonActionInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### ButtonRR_ActionTag


<!-- auto-summary:fields:ButtonRR_ActionTag -->

> **Summary.** Gameplay tag for button rr action tag.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayTag ButtonRR_ActionTag;
```

### ButtonRR_GA


<!-- auto-summary:fields:ButtonRR_GA -->

> **Summary.** Stored button rr ga value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> ButtonRR_GA;
```

### ButtonRU_ActionTag


<!-- auto-summary:fields:ButtonRU_ActionTag -->

> **Summary.** Gameplay tag for button ru action tag.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayTag ButtonRU_ActionTag;
```

### ButtonRU_GA


<!-- auto-summary:fields:ButtonRU_GA -->

> **Summary.** Stored button ru ga value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> ButtonRU_GA;
```

### ButtonRL_ActionTag


<!-- auto-summary:fields:ButtonRL_ActionTag -->

> **Summary.** Gameplay tag for button rl action tag.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayTag ButtonRL_ActionTag;
```

### ButtonRL_GA


<!-- auto-summary:fields:ButtonRL_GA -->

> **Summary.** Stored button rl ga value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> ButtonRL_GA;
```

### ButtonR2_ActionTag


<!-- auto-summary:fields:ButtonR2_ActionTag -->

> **Summary.** Gameplay tag for button r2 action tag.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayTag ButtonR2_ActionTag;
```

### ButtonR2_GA


<!-- auto-summary:fields:ButtonR2_GA -->

> **Summary.** Stored button r2 ga value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> ButtonR2_GA;
```

### ButtonL2OK_ActionTag


<!-- auto-summary:fields:ButtonL2OK_ActionTag -->

> **Summary.** Gameplay tag for button l2 ok action tag.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayTag ButtonL2OK_ActionTag;
```

### ButtonL2OK_GA


<!-- auto-summary:fields:ButtonL2OK_GA -->

> **Summary.** Stored button l2 ok ga value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> ButtonL2OK_GA;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerBase](MIAPlayerBase.md) | returns | [GetCurrentHoldingItemButtonActionInfo](MIAPlayerBase.md#fn-getcurrentholdingitembuttonactioninfo) |
| [FMIAHoldingItemInfo](MIAHoldingItemInfo.md) | property | `ButtonInfo` |
