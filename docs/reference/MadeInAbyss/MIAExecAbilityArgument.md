# FMIAExecAbilityArgument

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups exec ability argument fields including instigator, integer0 into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAExecAbilityArgument">Open this type in the interactive class reference</a>

```cpp
struct FMIAExecAbilityArgument
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### NotifyTag


<!-- auto-summary:fields:NotifyTag -->

> **Summary.** Gameplay tag for notify tag.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayTag NotifyTag;
```

### Integer0


<!-- auto-summary:fields:Integer0 -->

> **Summary.** Numeric value for integer0.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Integer0;
```

### Integer1


<!-- auto-summary:fields:Integer1 -->

> **Summary.** Numeric value for integer1.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Integer1;
```

### Vector


<!-- auto-summary:fields:Vector -->

> **Summary.** Vector value for vector.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector Vector;
```

### Location


<!-- auto-summary:fields:Location -->

> **Summary.** Spatial value for location.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector Location;
```

### Rotation


<!-- auto-summary:fields:Rotation -->

> **Summary.** Spatial value for rotation.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator Rotation;
```

### Instigator


<!-- auto-summary:fields:Instigator -->

> **Summary.** Reference to the instigator object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AActor* Instigator;
```

### Target


<!-- auto-summary:fields:Target -->

> **Summary.** Reference to the target object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AActor* Target;
```

### OptionalObject


<!-- auto-summary:fields:OptionalObject -->

> **Summary.** Reference to the optional object object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UObject* OptionalObject;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIACharacterBase](MIACharacterBase.md) | Input | [TryActivateAbilityByTagWithArgument / args](MIACharacterBase.md#fn-tryactivateabilitybytagwithargument) |
| [UMIAGAExecAbility](MIAGAExecAbility.md) | Input | [ExecAbilityWithArgument / args](MIAGAExecAbility.md#fn-execabilitywithargument) |
| [UMIAGA_CharacterBase](MIAGA_CharacterBase.md) | Input | [BP_SetArgument / args](MIAGA_CharacterBase.md#fn-bp_setargument) |
