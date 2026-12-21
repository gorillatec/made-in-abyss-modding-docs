# UMIABlueprintLibrary

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines blueprint library gameplay or editor data and behavior; extends blueprint function library.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIABlueprintLibrary">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIABlueprintLibrary : public UBlueprintFunctionLibrary
```

## Inheritance and interfaces

- `UBlueprintFunctionLibrary` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetCustomDepthProperty](#fn-setcustomdepthproperty) | callable; static |
| [SetActorRootComponent](#fn-setactorrootcomponent) | callable; static |
| [SetActorDisabled](#fn-setactordisabled) | callable; static |
| [ProjectWorldLocationToScreenWithDistance](#fn-projectworldlocationtoscreenwithdistance) | callable; static; world context |
| [IsWithEditor](#fn-iswitheditor) | pure; static |
| [IsValid_ThreadSafe](#fn-isvalid_threadsafe) | pure; static |
| [IsBuildShipping](#fn-isbuildshipping) | pure; static |
| [GetWorldContextObject](#fn-getworldcontextobject) | pure; static |
| [GetDefaultObject](#fn-getdefaultobject) | pure; static |
| [GetDefaultComponentsByClass](#fn-getdefaultcomponentsbyclass) | callable; static |
| [GetAllAnimNotifies](#fn-getallanimnotifies) | callable; static |
| [FindDefaultComponentByClass](#fn-finddefaultcomponentbyclass) | callable; static |
| [DisableComponentsSimulatePhysics](#fn-disablecomponentssimulatephysics) | callable; static |
| [CopyStaticMeshByComponent](#fn-copystaticmeshbycomponent) | callable; static |
| [CopyStaticMeshByClass](#fn-copystaticmeshbyclass) | callable; static |
| [CopyStaticMesh](#fn-copystaticmesh) | callable; static |
| [CopySkeletalMesh](#fn-copyskeletalmesh) | callable; static |
| [CalcProjectileLaunchVectorAndVelocity2](#fn-calcprojectilelaunchvectorandvelocity2) | callable; static |
| [CalcProjectileLaunchVectorAndVelocity](#fn-calcprojectilelaunchvectorandvelocity) | callable; static |
| [CalcProjectileLaunchVectorAndGravity](#fn-calcprojectilelaunchvectorandgravity) | callable; static |
| [ApplyExternalEffectContainerSpec](#fn-applyexternaleffectcontainerspec) | callable; static |
| [AddTargetsToEffectContainerSpec](#fn-addtargetstoeffectcontainerspec) | callable; static |

<a id="fn-setcustomdepthproperty"></a>
### SetCustomDepthProperty


<!-- auto-summary:methods:SetCustomDepthProperty -->

> **Summary.** The shipping implementation ignores stencilValue.

```cpp
UFUNCTION(BlueprintCallable)
static void SetCustomDepthProperty(ACharacter* chara, bool bOnOff, int32 stencilValue, bool bIncludeAttachChildren);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `chara` | Input | `ACharacter*` | — |
| `bOnOff` | Input | `bool` | — |
| `stencilValue` | Input | `int32` | — |
| `bIncludeAttachChildren` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setactorrootcomponent"></a>
### SetActorRootComponent


<!-- auto-summary:methods:SetActorRootComponent -->

> **Summary.** Sets actor root component.

```cpp
UFUNCTION(BlueprintCallable)
static bool SetActorRootComponent(AActor* Actor, USceneComponent* newRootComp);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Actor` | Input | `AActor*` | — |
| `newRootComp` | Input | `USceneComponent*` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setactordisabled"></a>
### SetActorDisabled


<!-- auto-summary:methods:SetActorDisabled -->

> **Summary.** Set hidden first, then invert the requested flag for collision and tick.

```cpp
UFUNCTION(BlueprintCallable)
static void SetActorDisabled(AActor* InActor, bool bDisable);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InActor` | Input | `AActor*` | — |
| `bDisable` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-projectworldlocationtoscreenwithdistance"></a>
### ProjectWorldLocationToScreenWithDistance


<!-- auto-summary:methods:ProjectWorldLocationToScreenWithDistance -->

> **Summary.** Handles project world location to screen with distance.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static bool ProjectWorldLocationToScreenWithDistance(UObject* WorldContextObject, FVector WorldLocation, FVector& ScreenLocation, bool bPlayerViewportRelative);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `UObject*` | — |
| `WorldLocation` | Input | `FVector` | — |
| `ScreenLocation` | Output reference | `FVector&` | — |
| `bPlayerViewportRelative` | Input | `bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-iswitheditor"></a>
### IsWithEditor


<!-- auto-summary:methods:IsWithEditor -->

> **Summary.** Reports whether the editor build is active; this shipping build returns false.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool IsWithEditor();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isvalid_threadsafe"></a>
### IsValid_ThreadSafe


<!-- auto-summary:methods:IsValid_ThreadSafe -->

> **Summary.** Checks whether the object is valid and not pending destruction.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool IsValid_ThreadSafe(const UObject* Obj);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Obj` | Input | `const UObject*` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isbuildshipping"></a>
### IsBuildShipping


<!-- auto-summary:methods:IsBuildShipping -->

> **Summary.** Always returns true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool IsBuildShipping();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getworldcontextobject"></a>
### GetWorldContextObject


<!-- auto-summary:methods:GetWorldContextObject -->

> **Summary.** Null target falls back to the virtual world getter on GEngine.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static UWorld* GetWorldContextObject(const UObject* Target);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Target` | Input | `const UObject*` | — |
| Return value | Output | `UWorld*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getdefaultobject"></a>
### GetDefaultObject


<!-- auto-summary:methods:GetDefaultObject -->

> **Summary.** Creates the default object on demand if the class exists.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static UObject* GetDefaultObject(UClass* ObjectClass);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ObjectClass` | Input | `UClass*` | — |
| Return value | Output | `UObject*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getdefaultcomponentsbyclass"></a>
### GetDefaultComponentsByClass


<!-- auto-summary:methods:GetDefaultComponentsByClass -->

> **Summary.** Return CDO components when present.

```cpp
UFUNCTION(BlueprintCallable)
static bool GetDefaultComponentsByClass(const TSubclassOf<AActor> InActorClass, const TSubclassOf<UActorComponent> InComponentClass, TArray<UActorComponent*>& OutComponents);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InActorClass` | Input | `const TSubclassOf<AActor>` | — |
| `InComponentClass` | Input | `const TSubclassOf<UActorComponent>` | — |
| `OutComponents` | Output reference | `TArray<UActorComponent*>&` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getallanimnotifies"></a>
### GetAllAnimNotifies


<!-- auto-summary:methods:GetAllAnimNotifies -->

> **Summary.** The output is emptied before checking the sequence.

```cpp
UFUNCTION(BlueprintCallable)
static void GetAllAnimNotifies(UAnimSequenceBase* animSeqBase, TArray<FAnimNotifyEvent>& outNotifies);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `animSeqBase` | Input | `UAnimSequenceBase*` | — |
| `outNotifies` | Output reference | `TArray<FAnimNotifyEvent>&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-finddefaultcomponentbyclass"></a>
### FindDefaultComponentByClass


<!-- auto-summary:methods:FindDefaultComponentByClass -->

> **Summary.** Finds default component by class.

```cpp
UFUNCTION(BlueprintCallable)
static UActorComponent* FindDefaultComponentByClass(const TSubclassOf<AActor> InActorClass, const TSubclassOf<UActorComponent> InComponentClass);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InActorClass` | Input | `const TSubclassOf<AActor>` | — |
| `InComponentClass` | Input | `const TSubclassOf<UActorComponent>` | — |
| Return value | Output | `UActorComponent*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-disablecomponentssimulatephysics"></a>
### DisableComponentsSimulatePhysics


<!-- auto-summary:methods:DisableComponentsSimulatePhysics -->

> **Summary.** Disable only simulating primitive components.

```cpp
UFUNCTION(BlueprintCallable)
static void DisableComponentsSimulatePhysics(AActor* InActor);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InActor` | Input | `AActor*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-copystaticmeshbycomponent"></a>
### CopyStaticMeshByComponent


<!-- auto-summary:methods:CopyStaticMeshByComponent -->

> **Summary.** Copies available mesh assets and materials onto the destination actor.

```cpp
UFUNCTION(BlueprintCallable)
static bool CopyStaticMeshByComponent(UStaticMeshComponent* srcMeshComp, AActor* dstActor);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `srcMeshComp` | Input | `UStaticMeshComponent*` | — |
| `dstActor` | Input | `AActor*` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-copystaticmeshbyclass"></a>
### CopyStaticMeshByClass


<!-- auto-summary:methods:CopyStaticMeshByClass -->

> **Summary.** Clear destination material overrides before copying the default static mesh and local scale.

```cpp
UFUNCTION(BlueprintCallable)
static bool CopyStaticMeshByClass(TSubclassOf<AActor> srcClass, AActor* dstActor);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `srcClass` | Input | `TSubclassOf<AActor>` | — |
| `dstActor` | Input | `AActor*` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-copystaticmesh"></a>
### CopyStaticMesh


<!-- auto-summary:methods:CopyStaticMesh -->

> **Summary.** Copies available mesh assets and materials onto the destination actor.

```cpp
UFUNCTION(BlueprintCallable)
static bool CopyStaticMesh(AActor* SrcActor, AActor* dstActor);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `SrcActor` | Input | `AActor*` | — |
| `dstActor` | Input | `AActor*` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-copyskeletalmesh"></a>
### CopySkeletalMesh


<!-- auto-summary:methods:CopySkeletalMesh -->

> **Summary.** Copy the first skeletal mesh and relative scale to an existing component.

```cpp
UFUNCTION(BlueprintCallable)
static bool CopySkeletalMesh(AActor* SrcActor, AActor* dstActor);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `SrcActor` | Input | `AActor*` | — |
| `dstActor` | Input | `AActor*` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-calcprojectilelaunchvectorandvelocity2"></a>
### CalcProjectileLaunchVectorAndVelocity2


<!-- auto-summary:methods:CalcProjectileLaunchVectorAndVelocity2 -->

> **Summary.** The denominator uses the sine lane of the initial line-of-sight pitch.

```cpp
UFUNCTION(BlueprintCallable)
static void CalcProjectileLaunchVectorAndVelocity2(const FVector& StartLoc, const FVector& TargetLoc, float heightOffset, float InitialSpeed, FVector& outLaunchVec, float& outLaunchVel, float& outLaunchPitch);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `StartLoc` | Input | `const FVector&` | — |
| `TargetLoc` | Input | `const FVector&` | — |
| `heightOffset` | Input | `float` | — |
| `InitialSpeed` | Input | `float` | — |
| `outLaunchVec` | Output reference | `FVector&` | — |
| `outLaunchVel` | Output reference | `float&` | — |
| `outLaunchPitch` | Output reference | `float&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-calcprojectilelaunchvectorandvelocity"></a>
### CalcProjectileLaunchVectorAndVelocity


<!-- auto-summary:methods:CalcProjectileLaunchVectorAndVelocity -->

> **Summary.** Preserves the two different gravity literals and max(heightOffset minus elevation.

```cpp
UFUNCTION(BlueprintCallable)
static void CalcProjectileLaunchVectorAndVelocity(const FVector& StartLoc, const FVector& TargetLoc, float heightOffset, FVector& outLaunchVec, float& outLaunchVel, float& outLaunchPitch);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `StartLoc` | Input | `const FVector&` | — |
| `TargetLoc` | Input | `const FVector&` | — |
| `heightOffset` | Input | `float` | — |
| `outLaunchVec` | Output reference | `FVector&` | — |
| `outLaunchVel` | Output reference | `float&` | — |
| `outLaunchPitch` | Output reference | `float&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-calcprojectilelaunchvectorandgravity"></a>
### CalcProjectileLaunchVectorAndGravity


<!-- auto-summary:methods:CalcProjectileLaunchVectorAndGravity -->

> **Summary.** Solves gravity from speed and height.

```cpp
UFUNCTION(BlueprintCallable)
static void CalcProjectileLaunchVectorAndGravity(const FVector& StartLoc, const FVector& TargetLoc, float heightOffset, float InitialSpeed, FVector& outLaunchVec, float& outGravity, float& outLaunchPitch);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `StartLoc` | Input | `const FVector&` | — |
| `TargetLoc` | Input | `const FVector&` | — |
| `heightOffset` | Input | `float` | — |
| `InitialSpeed` | Input | `float` | — |
| `outLaunchVec` | Output reference | `FVector&` | — |
| `outGravity` | Output reference | `float&` | — |
| `outLaunchPitch` | Output reference | `float&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-applyexternaleffectcontainerspec"></a>
### ApplyExternalEffectContainerSpec


<!-- auto-summary:methods:ApplyExternalEffectContainerSpec -->

> **Summary.** Applies external effect container spec.

```cpp
UFUNCTION(BlueprintCallable)
static TArray<FActiveGameplayEffectHandle> ApplyExternalEffectContainerSpec(const FMIAGameplayEffectContainerSpec& ContainerSpec);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ContainerSpec` | Input | `const FMIAGameplayEffectContainerSpec&` | [FMIAGameplayEffectContainerSpec](MIAGameplayEffectContainerSpec.md) |
| Return value | Output | `TArray<FActiveGameplayEffectHandle>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addtargetstoeffectcontainerspec"></a>
### AddTargetsToEffectContainerSpec


<!-- auto-summary:methods:AddTargetsToEffectContainerSpec -->

> **Summary.** Adds targets to effect container spec.

```cpp
UFUNCTION(BlueprintCallable)
static FMIAGameplayEffectContainerSpec AddTargetsToEffectContainerSpec(const FMIAGameplayEffectContainerSpec& ContainerSpec, const TArray<FHitResult>& HitResults, const TArray<AActor*>& TargetActors);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ContainerSpec` | Input | `const FMIAGameplayEffectContainerSpec&` | [FMIAGameplayEffectContainerSpec](MIAGameplayEffectContainerSpec.md) |
| `HitResults` | Input | `const TArray<FHitResult>&` | — |
| `TargetActors` | Input | `const TArray<AActor*>&` | — |
| Return value | Output | `FMIAGameplayEffectContainerSpec` | [FMIAGameplayEffectContainerSpec](MIAGameplayEffectContainerSpec.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
