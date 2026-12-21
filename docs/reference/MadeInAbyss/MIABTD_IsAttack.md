# UMIABTD_IsAttack

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines btd is attack gameplay or editor data and behavior; extends bt decorator.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIABTD_IsAttack">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIABTD_IsAttack : public UBTDecorator
```

## Inheritance and interfaces

- `UBTDecorator` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### bUseTarget


<!-- auto-summary:fields:bUseTarget -->

> **Summary.** Controls whether target is used.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bUseTarget;
```

### TargetKey


<!-- auto-summary:fields:TargetKey -->

> **Summary.** Stored target key value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FBlackboardKeySelector TargetKey;
```

### bSetAttacker


<!-- auto-summary:fields:bSetAttacker -->

> **Summary.** Boolean flag for set attacker.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bSetAttacker;
```

### AttackerKey


<!-- auto-summary:fields:AttackerKey -->

> **Summary.** Stored attacker key value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FBlackboardKeySelector AttackerKey;
```

### bPlayerOnly


<!-- auto-summary:fields:bPlayerOnly -->

> **Summary.** Boolean flag for player only.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bPlayerOnly;
```

### bFirstAttackOnly


<!-- auto-summary:fields:bFirstAttackOnly -->

> **Summary.** Boolean flag for first attack only.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bFirstAttackOnly;
```

### bUseEvadeRate


<!-- auto-summary:fields:bUseEvadeRate -->

> **Summary.** Controls whether evade rate is used.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bUseEvadeRate;
```
