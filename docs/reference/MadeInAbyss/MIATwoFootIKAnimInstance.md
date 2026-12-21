# UMIATwoFootIKAnimInstance

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for two foot ikanim instance.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIATwoFootIKAnimInstance">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIATwoFootIKAnimInstance : public UAnimInstance
```

## Inheritance and interfaces

- `UAnimInstance` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### FootEffectorPosL


<!-- auto-summary:fields:FootEffectorPosL -->

> **Summary.** Numeric value for foot effector pos l.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float FootEffectorPosL;
```

### FootEffectorPosR


<!-- auto-summary:fields:FootEffectorPosR -->

> **Summary.** Numeric value for foot effector pos r.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float FootEffectorPosR;
```

### FootJointLocL


<!-- auto-summary:fields:FootJointLocL -->

> **Summary.** Vector value for foot joint loc l.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector FootJointLocL;
```

### FootJointLocR


<!-- auto-summary:fields:FootJointLocR -->

> **Summary.** Vector value for foot joint loc r.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector FootJointLocR;
```

### FootRotationL


<!-- auto-summary:fields:FootRotationL -->

> **Summary.** Rotation value for foot rotation l.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator FootRotationL;
```

### FootRotationR


<!-- auto-summary:fields:FootRotationR -->

> **Summary.** Rotation value for foot rotation r.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator FootRotationR;
```

### HipOffset


<!-- auto-summary:fields:HipOffset -->

> **Summary.** Spatial value for hip offset.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float HipOffset;
```

### RefCharacter


<!-- auto-summary:fields:RefCharacter -->

> **Summary.** Reference to the ref character object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIACharacterBase* RefCharacter;
```

Connected types: [AMIACharacterBase](MIACharacterBase.md).

### Alpha


<!-- auto-summary:fields:Alpha -->

> **Summary.** Numeric value for alpha.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Alpha;
```
