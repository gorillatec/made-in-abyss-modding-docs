# FMIAMonsterAttackInfomation

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAMonsterAttackInfomation">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIAMonsterAttackInfomation
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### AttackPower

Header line 11 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AttackPower;
```

### FractureSite

Header line 14 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMonsFractureSite FractureSite;
```

Connected types: [EMonsFractureSite](EMonsFractureSite.md).

### FractureProbability

Header line 17 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float FractureProbability;
```

### AbnormalState

Header line 20 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMonsAbnormalState AbnormalState;
```

Connected types: [EMonsAbnormalState](EMonsAbnormalState.md).

### OccurAbnormal

Header line 23 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float OccurAbnormal;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAEnemyBase](MIAEnemyBase.md) | Output reference | [GetAttackInfo / OutAttackInfo](MIAEnemyBase.md#fn-getattackinfo) |
| [FMIAMonsterInfomation](MIAMonsterInfomation.md) | property | `AttackInfomations` |
