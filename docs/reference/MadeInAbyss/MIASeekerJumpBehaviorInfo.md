# FMIASeekerJumpBehaviorInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

```cpp
struct FMIASeekerJumpBehaviorInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### VerticalJump

Header line 10 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerJumpIndividualInfo VerticalJump;
```

Connected types: [FMIASeekerJumpIndividualInfo](MIASeekerJumpIndividualInfo.md).

### LongJump

Header line 13 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerJumpIndividualInfo LongJump;
```

Connected types: [FMIASeekerJumpIndividualInfo](MIASeekerJumpIndividualInfo.md).

### LockOnForwardJump

Header line 16 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerJumpIndividualInfo LockOnForwardJump;
```

Connected types: [FMIASeekerJumpIndividualInfo](MIASeekerJumpIndividualInfo.md).

### LockOnBackJump

Header line 19 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerJumpIndividualInfo LockOnBackJump;
```

Connected types: [FMIASeekerJumpIndividualInfo](MIASeekerJumpIndividualInfo.md).

### LockOnLeftJump

Header line 22 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerJumpIndividualInfo LockOnLeftJump;
```

Connected types: [FMIASeekerJumpIndividualInfo](MIASeekerJumpIndividualInfo.md).

### LockOnRightJump

Header line 25 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerJumpIndividualInfo LockOnRightJump;
```

Connected types: [FMIASeekerJumpIndividualInfo](MIASeekerJumpIndividualInfo.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIASeekerJumpInfo](MIASeekerJumpInfo.md) | property | `Normal` |
