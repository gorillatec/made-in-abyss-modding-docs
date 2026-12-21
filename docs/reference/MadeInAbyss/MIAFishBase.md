# AMIAFishBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared fish behavior and data; extends character.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAFishBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAFishBase : public ACharacter
```

## Inheritance and interfaces

- `ACharacter` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SubclassToFishID](#fn-subclasstofishid) | callable; static |
| [StartedEat](#fn-startedeat) | callable |
| [SetTargetPoint](#fn-settargetpoint) | overridable native event; callable |
| [SetApproachSpeed](#fn-setapproachspeed) | callable |
| [RotateToFishhook](#fn-rotatetofishhook) | callable |
| [OverwriteAnimSpeed](#fn-overwriteanimspeed) | callable |
| [MoveToFishhook](#fn-movetofishhook) | callable |
| [MoveStopAndReset](#fn-movestopandreset) | callable |
| [GetBitingTime](#fn-getbitingtime) | pure |
| [FishhookThrown](#fn-fishhookthrown) | callable |

<a id="fn-subclasstofishid"></a>
### SubclassToFishID


<!-- auto-summary:methods:SubclassToFishID -->

> **Summary.** Parses the four-character substring starting at index 3 as a decimal ID.

```cpp
UFUNCTION(BlueprintCallable)
static int32 SubclassToFishID(const TSubclassOf<AMIAFishBase> SubClass);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `SubClass` | Input | `const TSubclassOf<AMIAFishBase>` | [AMIAFishBase](MIAFishBase.md) |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-startedeat"></a>
### StartedEat


<!-- auto-summary:methods:StartedEat -->

> **Summary.** Handles started eat.

```cpp
UFUNCTION(BlueprintCallable)
void StartedEat();
```

**Target:** a live `AMIAFishBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-settargetpoint"></a>
### SetTargetPoint


<!-- auto-summary:methods:SetTargetPoint -->

> **Summary.** Sets target point.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void SetTargetPoint(AActor* TargetPoint);
```

**Target:** a live `AMIAFishBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TargetPoint` | Input | `AActor*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setapproachspeed"></a>
### SetApproachSpeed


<!-- auto-summary:methods:SetApproachSpeed -->

> **Summary.** Sets approach speed.

```cpp
UFUNCTION(BlueprintCallable)
void SetApproachSpeed();
```

**Target:** a live `AMIAFishBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-rotatetofishhook"></a>
### RotateToFishhook


<!-- auto-summary:methods:RotateToFishhook -->

> **Summary.** Handles rotate to fishhook.

```cpp
UFUNCTION(BlueprintCallable)
void RotateToFishhook(const FVector Fishhook, const float Interp);
```

**Target:** a live `AMIAFishBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Fishhook` | Input | `const FVector` | — |
| `Interp` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-overwriteanimspeed"></a>
### OverwriteAnimSpeed


<!-- auto-summary:methods:OverwriteAnimSpeed -->

> **Summary.** Handles overwrite anim speed.

```cpp
UFUNCTION(BlueprintCallable)
void OverwriteAnimSpeed(const float Speed);
```

**Target:** a live `AMIAFishBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Speed` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-movetofishhook"></a>
### MoveToFishhook


<!-- auto-summary:methods:MoveToFishhook -->

> **Summary.** Moves to fishhook.

```cpp
UFUNCTION(BlueprintCallable)
void MoveToFishhook(const FVector Fishhook);
```

**Target:** a live `AMIAFishBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Fishhook` | Input | `const FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-movestopandreset"></a>
### MoveStopAndReset


<!-- auto-summary:methods:MoveStopAndReset -->

> **Summary.** Moves stop and reset.

```cpp
UFUNCTION(BlueprintCallable)
void MoveStopAndReset();
```

**Target:** a live `AMIAFishBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getbitingtime"></a>
### GetBitingTime


<!-- auto-summary:methods:GetBitingTime -->

> **Summary.** Returns biting time.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetBitingTime() const;
```

**Target:** a live `AMIAFishBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-fishhookthrown"></a>
### FishhookThrown


<!-- auto-summary:methods:FishhookThrown -->

> **Summary.** Handles fishhook thrown.

```cpp
UFUNCTION(BlueprintCallable)
void FishhookThrown(const bool InFlag, const FVector InPoint);
```

**Target:** a live `AMIAFishBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InFlag` | Input | `const bool` | — |
| `InPoint` | Input | `const FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### BTAsset


<!-- auto-summary:fields:BTAsset -->

> **Summary.** Reference to the bt asset object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBehaviorTree* BTAsset;
```

### BBAsset


<!-- auto-summary:fields:BBAsset -->

> **Summary.** Reference to the bb asset object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlackboardData* BBAsset;
```

### IdleSwimAsset


<!-- auto-summary:fields:IdleSwimAsset -->

> **Summary.** Reference to the idle swim asset object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpaceBase* IdleSwimAsset;
```

### MontageSprint


<!-- auto-summary:fields:MontageSprint -->

> **Summary.** Reference to the montage sprint object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* MontageSprint;
```

### AnimPeck


<!-- auto-summary:fields:AnimPeck -->

> **Summary.** Reference to the anim peck object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimSequence* AnimPeck;
```

### AnimEat


<!-- auto-summary:fields:AnimEat -->

> **Summary.** Reference to the anim eat object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimSequence* AnimEat;
```

### AnimTumble


<!-- auto-summary:fields:AnimTumble -->

> **Summary.** Reference to the anim tumble object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimSequence* AnimTumble;
```

### AnimFishedUp


<!-- auto-summary:fields:AnimFishedUp -->

> **Summary.** Reference to the anim fished up object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimationAsset* AnimFishedUp;
```

### FishID


<!-- auto-summary:fields:FishID -->

> **Summary.** Identifier for fish.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 FishID;
```

### bEating


<!-- auto-summary:fields:bEating -->

> **Summary.** Boolean flag for eating.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bEating;
```

### bCaught


<!-- auto-summary:fields:bCaught -->

> **Summary.** Boolean flag for caught.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bCaught;
```

### RefAnim


<!-- auto-summary:fields:RefAnim -->

> **Summary.** Reference to the ref anim object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAFishAnimBase* RefAnim;
```

Connected types: [UMIAFishAnimBase](MIAFishAnimBase.md).

### DefaultSwimSpeed


<!-- auto-summary:fields:DefaultSwimSpeed -->

> **Summary.** Rate or multiplier for default swim speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DefaultSwimSpeed;
```

### bOverwriteSpeed


<!-- auto-summary:fields:bOverwriteSpeed -->

> **Summary.** Boolean flag for overwrite speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bOverwriteSpeed;
```

### ApproachRate


<!-- auto-summary:fields:ApproachRate -->

> **Summary.** Rate or multiplier for approach rate.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ApproachRate;
```

### ApproachSpeedScale


<!-- auto-summary:fields:ApproachSpeedScale -->

> **Summary.** Rate or multiplier for approach speed scale.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ApproachSpeedScale;
```

### AIController


<!-- auto-summary:fields:AIController -->

> **Summary.** Reference to the artificial intelligence controller object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAFishControllerBase* AIController;
```

Connected types: [AMIAFishControllerBase](MIAFishControllerBase.md).

### HookPoint


<!-- auto-summary:fields:HookPoint -->

> **Summary.** Reference to the hook point object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USceneComponent* HookPoint;
```

### HookPointSocketName


<!-- auto-summary:fields:HookPointSocketName -->

> **Summary.** Stored hook point socket name value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName HookPointSocketName;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAFishControllerBase](MIAFishControllerBase.md) | property | `OwnerPawn` |
| [AMIAFishSpawn](MIAFishSpawn.md) | property | `SpawnedList` |
| [FFishSpawnInfo](FishSpawnInfo.md) | property | `Fish` |
| [UMIAFishAnimBase](MIAFishAnimBase.md) | property | `OwningCharacter` |
