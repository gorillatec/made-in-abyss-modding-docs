# AMIAFishBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 83 · C++ access: `public` · callable; static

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

Header line 86 · C++ access: `public` · callable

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

Header line 89 · C++ access: `public` · overridable native event; callable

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

Header line 92 · C++ access: `public` · callable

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

Header line 95 · C++ access: `public` · callable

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

Header line 98 · C++ access: `public` · callable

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

Header line 101 · C++ access: `public` · callable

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

Header line 104 · C++ access: `public` · callable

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

Header line 107 · C++ access: `public` · pure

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

Header line 110 · C++ access: `public` · callable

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

Header line 24 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBehaviorTree* BTAsset;
```

### BBAsset

Header line 27 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlackboardData* BBAsset;
```

### IdleSwimAsset

Header line 30 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpaceBase* IdleSwimAsset;
```

### MontageSprint

Header line 33 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* MontageSprint;
```

### AnimPeck

Header line 36 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimSequence* AnimPeck;
```

### AnimEat

Header line 39 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimSequence* AnimEat;
```

### AnimTumble

Header line 42 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimSequence* AnimTumble;
```

### AnimFishedUp

Header line 45 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimationAsset* AnimFishedUp;
```

### FishID

Header line 48 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 FishID;
```

### bEating

Header line 51 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bEating;
```

### bCaught

Header line 54 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bCaught;
```

### RefAnim

Header line 57 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAFishAnimBase* RefAnim;
```

Connected types: [UMIAFishAnimBase](MIAFishAnimBase.md).

### DefaultSwimSpeed

Header line 60 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DefaultSwimSpeed;
```

### bOverwriteSpeed

Header line 63 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bOverwriteSpeed;
```

### ApproachRate

Header line 66 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ApproachRate;
```

### ApproachSpeedScale

Header line 69 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ApproachSpeedScale;
```

### AIController

Header line 72 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAFishControllerBase* AIController;
```

Connected types: [AMIAFishControllerBase](MIAFishControllerBase.md).

### HookPoint

Header line 75 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USceneComponent* HookPoint;
```

### HookPointSocketName

Header line 78 · C++ `public` · read/write in Blueprint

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
