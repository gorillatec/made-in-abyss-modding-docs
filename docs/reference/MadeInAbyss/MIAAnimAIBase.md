# UMIAAnimAIBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAAnimAIBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAAnimAIBase : public UMIAAnimInstanceBase
```

## Inheritance and interfaces

- [UMIAAnimInstanceBase](MIAAnimInstanceBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [WeaponEquip](#fn-weaponequip) | callable |
| [SetZWalk](#fn-setzwalk) | callable |
| [SetWalkAim](#fn-setwalkaim) | callable |
| [SetAimingMode](#fn-setaimingmode) | callable |
| [ResetAimingMode](#fn-resetaimingmode) | callable |
| [GetAimOffsetMax](#fn-getaimoffsetmax) | callable |
| [AimingToTarget](#fn-aimingtotarget) | callable |

<a id="fn-weaponequip"></a>
### WeaponEquip

Header line 97 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void WeaponEquip(bool bEquip, bool bWithMotion);
```

**Target:** a live `UMIAAnimAIBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bEquip` | Input | `bool` | — |
| `bWithMotion` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setzwalk"></a>
### SetZWalk

Header line 100 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetZWalk(bool flag);
```

**Target:** a live `UMIAAnimAIBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `flag` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setwalkaim"></a>
### SetWalkAim

Header line 103 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetWalkAim(float InAimTarget, bool bForce);
```

**Target:** a live `UMIAAnimAIBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InAimTarget` | Input | `float` | — |
| `bForce` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setaimingmode"></a>
### SetAimingMode

Header line 106 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetAimingMode(UBlendSpaceBase* Asset, UAnimMontage* Montage);
```

**Target:** a live `UMIAAnimAIBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Asset` | Input | `UBlendSpaceBase*` | — |
| `Montage` | Input | `UAnimMontage*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-resetaimingmode"></a>
### ResetAimingMode

Header line 109 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void ResetAimingMode();
```

**Target:** a live `UMIAAnimAIBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getaimoffsetmax"></a>
### GetAimOffsetMax

Header line 112 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void GetAimOffsetMax(float& Up, float& Down, float& Right, float& Left);
```

**Target:** a live `UMIAAnimAIBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Up` | Output reference | `float&` | — |
| `Down` | Output reference | `float&` | — |
| `Right` | Output reference | `float&` | — |
| `Left` | Output reference | `float&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-aimingtotarget"></a>
### AimingToTarget

Header line 115 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void AimingToTarget(const FVector Muzzle, const FVector Target, float InterpSpeed);
```

**Target:** a live `UMIAAnimAIBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Muzzle` | Input | `const FVector` | — |
| `Target` | Input | `const FVector` | — |
| `InterpSpeed` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### OwningCharacter

Header line 17 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAAICharacterBase* OwningCharacter;
```

Connected types: [AMIAAICharacterBase](MIAAICharacterBase.md).

### IdleWalkRun

Header line 20 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpaceBase* IdleWalkRun;
```

### IdleDash

Header line 23 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpaceBase* IdleDash;
```

### IdleWalkRunWeapon

Header line 26 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpaceBase* IdleWalkRunWeapon;
```

### IdleWalkRunAiming

Header line 29 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpaceBase* IdleWalkRunAiming;
```

### NumbnessAsset

Header line 32 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimSequence* NumbnessAsset;
```

### BindAsset

Header line 35 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimSequence* BindAsset;
```

### IdleStartPosition

Header line 38 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float IdleStartPosition;
```

### WalkSpeed

Header line 41 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float WalkSpeed;
```

### ForwardSpeed

Header line 44 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ForwardSpeed;
```

### RightSpeed

Header line 47 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RightSpeed;
```

### WalkAimAngle

Header line 50 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float WalkAimAngle;
```

### FlySpeed

Header line 53 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float FlySpeed;
```

### AimType

Header line 56 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 AimType;
```

### AimOffsetAsset

Header line 59 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpaceBase* AimOffsetAsset;
```

### AimOffset

Header line 62 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector2D AimOffset;
```

### BlendSpaceAsset

Header line 65 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpaceBase* BlendSpaceAsset;
```

### bIsDash

Header line 68 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsDash;
```

### bIsNumbness

Header line 71 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsNumbness;
```

### bIsBind

Header line 74 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsBind;
```

### bIsBack

Header line 77 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsBack;
```

### MoveBlendWeight

Header line 80 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MoveBlendWeight;
```

### ZAimBlendWeight

Header line 83 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ZAimBlendWeight;
```

### UpperBlendWeight

Header line 86 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float UpperBlendWeight;
```

### bZWalk

Header line 89 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bZWalk;
```

### SnapshotAlpha

Header line 92 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SnapshotAlpha;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAAICharacterBase](MIAAICharacterBase.md) | property | `RefAnimAI` |
