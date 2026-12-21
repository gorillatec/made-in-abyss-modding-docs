# UMIAANS_Move

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAANS_Move">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAANS_Move : public UAnimNotifyState
```

## Inheritance and interfaces

- `UAnimNotifyState` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### MoveAxis

Header line 14 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector MoveAxis;
```

### MoveDistance

Header line 17 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MoveDistance;
```

### EasingFunc

Header line 20 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TEnumAsByte<EEasingFunc::Type> EasingFunc;
```

Connected types: [Type](../CascadeExtensionPlugin/ESpaceAxis.md).

### bInAir

Header line 23 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bInAir;
```

### MaxWalkSpeed

Header line 26 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MaxWalkSpeed;
```

### MaxWalkAcceleration

Header line 29 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MaxWalkAcceleration;
```

### SpaceConvertType

Header line 32 · C++ `public` · no Blueprint read/write flag

```cpp
UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
EMIAMoveNotifySpaceConvertType SpaceConvertType;
```

Connected types: [EMIAMoveNotifySpaceConvertType](EMIAMoveNotifySpaceConvertType.md).

### IDTag

Header line 35 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayTag IDTag;
```
