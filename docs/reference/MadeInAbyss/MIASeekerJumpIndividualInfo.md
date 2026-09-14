# FMIASeekerJumpIndividualInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

```cpp
struct FMIASeekerJumpIndividualInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### StartMontage

Header line 11 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* StartMontage;
```

### LoopMontage

Header line 14 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* LoopMontage;
```

### EndMontage

Header line 17 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* EndMontage;
```

### StartFromStaggerMontage

Header line 20 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* StartFromStaggerMontage;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIASeekerJumpBehaviorInfo](MIASeekerJumpBehaviorInfo.md) | property | `LockOnBackJump` |
| [FMIASeekerJumpBehaviorInfo](MIASeekerJumpBehaviorInfo.md) | property | `LockOnForwardJump` |
| [FMIASeekerJumpBehaviorInfo](MIASeekerJumpBehaviorInfo.md) | property | `LockOnLeftJump` |
| [FMIASeekerJumpBehaviorInfo](MIASeekerJumpBehaviorInfo.md) | property | `LockOnRightJump` |
| [FMIASeekerJumpBehaviorInfo](MIASeekerJumpBehaviorInfo.md) | property | `LongJump` |
| [FMIASeekerJumpBehaviorInfo](MIASeekerJumpBehaviorInfo.md) | property | `VerticalJump` |
