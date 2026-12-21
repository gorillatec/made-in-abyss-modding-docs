# UMIAGA_Player_Cooking

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 73 · C++ access: `private` · callable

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

Header line 76 · C++ access: `private` · callable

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

Header line 79 · C++ access: `private` · callable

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

Header line 82 · C++ access: `private` · callable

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

Header line 85 · C++ access: `private` · callable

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

Header line 89 · C++ access: `public` · pure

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

Header line 92 · C++ access: `public` · pure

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

Header line 95 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 98 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 23 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* Montage;
```

### StoveClass

Header line 26 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<AActor> StoveClass;
```

### CookedFoodInfoSet

Header line 29 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIACookedFoodInfoSet* CookedFoodInfoSet;
```

Connected types: [UMIACookedFoodInfoSet](MIACookedFoodInfoSet.md).

### CookingTime

Header line 32 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CookingTime;
```

### CookedItemId

Header line 35 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 CookedItemId;
```

### SpawnStoveOffsetLocation

Header line 38 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector SpawnStoveOffsetLocation;
```

### SpawnStoveOffsetRotation

Header line 41 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator SpawnStoveOffsetRotation;
```

### RefCamera

Header line 44 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIATPSCameraBase* RefCamera;
```

Connected types: [AMIATPSCameraBase](MIATPSCameraBase.md).

### RefCutsceneCamera

Header line 47 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
ACineCameraActor* RefCutsceneCamera;
```

### RefCookingCamera

Header line 50 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
ACameraActor* RefCookingCamera;
```

### LoadObjectPath

Header line 53 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FSoftObjectPath LoadObjectPath;
```

### SpawnedStove

Header line 57 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AActor* SpawnedStove;
```

### SpawnedCookedFood

Header line 60 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AActor* SpawnedCookedFood;
```

### SpawnedCineCamera

Header line 63 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
ACineCameraActor* SpawnedCineCamera;
```

### CurrentPlayMontageTask

Header line 66 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UGameplayTask* CurrentPlayMontageTask;
```
