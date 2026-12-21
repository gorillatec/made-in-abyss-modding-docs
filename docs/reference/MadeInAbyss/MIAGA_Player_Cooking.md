# UMIAGA_Player_Cooking

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines ga player cooking gameplay or editor data and behavior; extends ga player base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_Cooking">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_Cooking : public UMIAGA_PlayerBase
```

## Inheritance and interfaces

- [UMIAGA_PlayerBase](MIAGA_PlayerBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnTick](#fn-ontick) | callable |
| [OnPlayMontageFailed](#fn-onplaymontagefailed) | callable |
| [OnPlayMontageCompleted](#fn-onplaymontagecompleted) | callable |
| [OnExpiredFadeInWait](#fn-onexpiredfadeinwait) | callable |
| [OnExpiredCookingTime](#fn-onexpiredcookingtime) | callable |
| [GetCurrentFoodId](#fn-getcurrentfoodid) | pure |
| [GetCurrentEffectType](#fn-getcurrenteffecttype) | pure |
| [BP_PlayCutscene](#fn-bp_playcutscene) | Blueprint implementation event; callable |
| [BP_OnEndCutscene](#fn-bp_onendcutscene) | Blueprint implementation event; callable |

<a id="fn-ontick"></a>
### OnTick


<!-- auto-summary:methods:OnTick -->

> **Summary.** Handles the tick event.

```cpp
UFUNCTION(BlueprintCallable)
void OnTick(float deltaTime);
```

**Target:** a live `UMIAGA_Player_Cooking` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onplaymontagefailed"></a>
### OnPlayMontageFailed


<!-- auto-summary:methods:OnPlayMontageFailed -->

> **Summary.** Handles the play montage failed event.

```cpp
UFUNCTION(BlueprintCallable)
void OnPlayMontageFailed();
```

**Target:** a live `UMIAGA_Player_Cooking` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onplaymontagecompleted"></a>
### OnPlayMontageCompleted


<!-- auto-summary:methods:OnPlayMontageCompleted -->

> **Summary.** Handles the play montage completed event.

```cpp
UFUNCTION(BlueprintCallable)
void OnPlayMontageCompleted();
```

**Target:** a live `UMIAGA_Player_Cooking` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onexpiredfadeinwait"></a>
### OnExpiredFadeInWait


<!-- auto-summary:methods:OnExpiredFadeInWait -->

> **Summary.** Handles the expired fade in wait event.

```cpp
UFUNCTION(BlueprintCallable)
void OnExpiredFadeInWait();
```

**Target:** a live `UMIAGA_Player_Cooking` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onexpiredcookingtime"></a>
### OnExpiredCookingTime


<!-- auto-summary:methods:OnExpiredCookingTime -->

> **Summary.** Handles the expired cooking time event.

```cpp
UFUNCTION(BlueprintCallable)
void OnExpiredCookingTime();
```

**Target:** a live `UMIAGA_Player_Cooking` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrentfoodid"></a>
### GetCurrentFoodId


<!-- auto-summary:methods:GetCurrentFoodId -->

> **Summary.** Returns current food identifier data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetCurrentFoodId() const;
```

**Target:** a live `UMIAGA_Player_Cooking` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrenteffecttype"></a>
### GetCurrentEffectType


<!-- auto-summary:methods:GetCurrentEffectType -->

> **Summary.** Returns current effect type data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
EMIACookingEffectType GetCurrentEffectType() const;
```

**Target:** a live `UMIAGA_Player_Cooking` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `EMIACookingEffectType` | [EMIACookingEffectType](EMIACookingEffectType.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_playcutscene"></a>
### BP_PlayCutscene


<!-- auto-summary:methods:BP_PlayCutscene -->

> **Summary.** Performs Blueprint play cutscene using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_PlayCutscene();
```

**Target:** a live `UMIAGA_Player_Cooking` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onendcutscene"></a>
### BP_OnEndCutscene


<!-- auto-summary:methods:BP_OnEndCutscene -->

> **Summary.** Performs Blueprint on end cutscene using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnEndCutscene();
```

**Target:** a live `UMIAGA_Player_Cooking` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Montage


<!-- auto-summary:fields:Montage -->

> **Summary.** Reference to the montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* Montage;
```

### StoveClass


<!-- auto-summary:fields:StoveClass -->

> **Summary.** Stored stove class value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<AActor> StoveClass;
```

### CookedFoodInfoSet


<!-- auto-summary:fields:CookedFoodInfoSet -->

> **Summary.** Reference to the cooked food information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIACookedFoodInfoSet* CookedFoodInfoSet;
```

Connected types: [UMIACookedFoodInfoSet](MIACookedFoodInfoSet.md).

### CookingTime


<!-- auto-summary:fields:CookingTime -->

> **Summary.** Timing value for cooking time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CookingTime;
```

### CookedItemId


<!-- auto-summary:fields:CookedItemId -->

> **Summary.** Identifier for cooked item.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 CookedItemId;
```

### SpawnStoveOffsetLocation


<!-- auto-summary:fields:SpawnStoveOffsetLocation -->

> **Summary.** Spatial value for spawn stove offset location.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector SpawnStoveOffsetLocation;
```

### SpawnStoveOffsetRotation


<!-- auto-summary:fields:SpawnStoveOffsetRotation -->

> **Summary.** Spatial value for spawn stove offset rotation.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator SpawnStoveOffsetRotation;
```

### RefCamera


<!-- auto-summary:fields:RefCamera -->

> **Summary.** Reference to the ref camera object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIATPSCameraBase* RefCamera;
```

Connected types: [AMIATPSCameraBase](MIATPSCameraBase.md).

### RefCutsceneCamera


<!-- auto-summary:fields:RefCutsceneCamera -->

> **Summary.** Reference to the ref cutscene camera object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
ACineCameraActor* RefCutsceneCamera;
```

### RefCookingCamera


<!-- auto-summary:fields:RefCookingCamera -->

> **Summary.** Reference to the ref cooking camera object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
ACameraActor* RefCookingCamera;
```

### LoadObjectPath


<!-- auto-summary:fields:LoadObjectPath -->

> **Summary.** Stored load object path value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FSoftObjectPath LoadObjectPath;
```

### SpawnedStove


<!-- auto-summary:fields:SpawnedStove -->

> **Summary.** Reference to the spawned stove object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AActor* SpawnedStove;
```

### SpawnedCookedFood


<!-- auto-summary:fields:SpawnedCookedFood -->

> **Summary.** Reference to the spawned cooked food object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AActor* SpawnedCookedFood;
```

### SpawnedCineCamera


<!-- auto-summary:fields:SpawnedCineCamera -->

> **Summary.** Reference to the spawned cine camera object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
ACineCameraActor* SpawnedCineCamera;
```

### CurrentPlayMontageTask


<!-- auto-summary:fields:CurrentPlayMontageTask -->

> **Summary.** Reference to the current play montage task object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UGameplayTask* CurrentPlayMontageTask;
```
