# UMIAGA_Player_FishingBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared ga player fishing behavior and data; extends ga player base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_FishingBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_FishingBase : public UMIAGA_PlayerBase
```

## Inheritance and interfaces

- [UMIAGA_PlayerBase](MIAGA_PlayerBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnPulledHookSuccess](#fn-onpulledhooksuccess) | callable |
| [OnPulledHookFail](#fn-onpulledhookfail) | callable |
| [OnItemBroken](#fn-onitembroken) | callable |
| [OnEntryWaterSurface](#fn-onentrywatersurface) | callable |
| [OnEndPlayGotFish](#fn-onendplaygotfish) | callable |
| [OnEndPlayFishOn](#fn-onendplayfishon) | callable |
| [OnEndPlayFailed](#fn-onendplayfailed) | callable |
| [OnEndPlayCatchFish](#fn-onendplaycatchfish) | callable |
| [OnEndPlayCastHookFailed](#fn-onendplaycasthookfailed) | callable |
| [OnEndPlayCastHook](#fn-onendplaycasthook) | callable |
| [OnEndMoveToFishingPoint](#fn-onendmovetofishingpoint) | callable |
| [GetCastStartLocationAndRotation](#fn-getcaststartlocationandrotation) | pure |
| [BP_PlayPiranhaSequence](#fn-bp_playpiranhasequence) | Blueprint implementation event; callable |
| [BP_PlayGotFish](#fn-bp_playgotfish) | Blueprint implementation event; callable |
| [BP_PlayFishOn](#fn-bp_playfishon) | Blueprint implementation event; callable |
| [BP_PlayFailed](#fn-bp_playfailed) | Blueprint implementation event; callable |
| [BP_PlayCatchFish](#fn-bp_playcatchfish) | Blueprint implementation event; callable |
| [BP_PlayCastHookFailed](#fn-bp_playcasthookfailed) | Blueprint implementation event; callable |
| [BP_PlayCastHook](#fn-bp_playcasthook) | Blueprint implementation event; callable |
| [BP_OnHitWaterSurface](#fn-bp_onhitwatersurface) | Blueprint implementation event; callable |
| [BP_OnExitWaterSurface](#fn-bp_onexitwatersurface) | Blueprint implementation event; callable |
| [BP_OnEntryWaterSurface](#fn-bp_onentrywatersurface) | Blueprint implementation event; callable |
| [BP_OnEndPiranhaSequence](#fn-bp_onendpiranhasequence) | Blueprint implementation event; callable |
| [BP_OnEndCutscene](#fn-bp_onendcutscene) | Blueprint implementation event; callable |
| [BP_MoveToFishingPoint](#fn-bp_movetofishingpoint) | Blueprint implementation event; callable |

<a id="fn-onpulledhooksuccess"></a>
### OnPulledHookSuccess


<!-- auto-summary:methods:OnPulledHookSuccess -->

> **Summary.** Handles the pulled hook success event.

```cpp
UFUNCTION(BlueprintCallable)
void OnPulledHookSuccess();
```

**Target:** a live `UMIAGA_Player_FishingBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onpulledhookfail"></a>
### OnPulledHookFail


<!-- auto-summary:methods:OnPulledHookFail -->

> **Summary.** Handles the pulled hook fail event.

```cpp
UFUNCTION(BlueprintCallable)
void OnPulledHookFail();
```

**Target:** a live `UMIAGA_Player_FishingBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onitembroken"></a>
### OnItemBroken


<!-- auto-summary:methods:OnItemBroken -->

> **Summary.** Handles the item broken event.

```cpp
UFUNCTION(BlueprintCallable)
void OnItemBroken();
```

**Target:** a live `UMIAGA_Player_FishingBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onentrywatersurface"></a>
### OnEntryWaterSurface


<!-- auto-summary:methods:OnEntryWaterSurface -->

> **Summary.** Handles the entry water surface event.

```cpp
UFUNCTION(BlueprintCallable)
void OnEntryWaterSurface(const FVector& EntryPoint, const FRotator& surfaceRot);
```

**Target:** a live `UMIAGA_Player_FishingBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `EntryPoint` | Input | `const FVector&` | — |
| `surfaceRot` | Input | `const FRotator&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onendplaygotfish"></a>
### OnEndPlayGotFish


<!-- auto-summary:methods:OnEndPlayGotFish -->

> **Summary.** Uses an explicit fishing-point context and the SDK cable attachment API.

```cpp
UFUNCTION(BlueprintCallable)
void OnEndPlayGotFish();
```

**Target:** a live `UMIAGA_Player_FishingBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onendplayfishon"></a>
### OnEndPlayFishOn


<!-- auto-summary:methods:OnEndPlayFishOn -->

> **Summary.** Has no local gameplay work; the reviewed native body only releases its value arguments.

```cpp
UFUNCTION(BlueprintCallable)
void OnEndPlayFishOn();
```

**Target:** a live `UMIAGA_Player_FishingBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onendplayfailed"></a>
### OnEndPlayFailed


<!-- auto-summary:methods:OnEndPlayFailed -->

> **Summary.** Replays the mapped fishing transitions.

```cpp
UFUNCTION(BlueprintCallable)
void OnEndPlayFailed();
```

**Target:** a live `UMIAGA_Player_FishingBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onendplaycatchfish"></a>
### OnEndPlayCatchFish


<!-- auto-summary:methods:OnEndPlayCatchFish -->

> **Summary.** Replays the mapped fishing transitions.

```cpp
UFUNCTION(BlueprintCallable)
void OnEndPlayCatchFish();
```

**Target:** a live `UMIAGA_Player_FishingBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onendplaycasthookfailed"></a>
### OnEndPlayCastHookFailed


<!-- auto-summary:methods:OnEndPlayCastHookFailed -->

> **Summary.** Handles the end play cast hook failed event.

```cpp
UFUNCTION(BlueprintCallable)
void OnEndPlayCastHookFailed();
```

**Target:** a live `UMIAGA_Player_FishingBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onendplaycasthook"></a>
### OnEndPlayCastHook


<!-- auto-summary:methods:OnEndPlayCastHook -->

> **Summary.** Replays the mapped fishing transitions.

```cpp
UFUNCTION(BlueprintCallable)
void OnEndPlayCastHook();
```

**Target:** a live `UMIAGA_Player_FishingBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onendmovetofishingpoint"></a>
### OnEndMoveToFishingPoint


<!-- auto-summary:methods:OnEndMoveToFishingPoint -->

> **Summary.** Replays the mapped fishing transitions.

```cpp
UFUNCTION(BlueprintCallable)
void OnEndMoveToFishingPoint();
```

**Target:** a live `UMIAGA_Player_FishingBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcaststartlocationandrotation"></a>
### GetCastStartLocationAndRotation


<!-- auto-summary:methods:GetCastStartLocationAndRotation -->

> **Summary.** Writes the out location, out rotation.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
void GetCastStartLocationAndRotation(FVector& OutLocation, FRotator& OutRotation) const;
```

**Target:** a live `UMIAGA_Player_FishingBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OutLocation` | Output reference | `FVector&` | — |
| `OutRotation` | Output reference | `FRotator&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_playpiranhasequence"></a>
### BP_PlayPiranhaSequence


<!-- auto-summary:methods:BP_PlayPiranhaSequence -->

> **Summary.** Performs Blueprint play piranha sequence using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_PlayPiranhaSequence();
```

**Target:** a live `UMIAGA_Player_FishingBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_playgotfish"></a>
### BP_PlayGotFish


<!-- auto-summary:methods:BP_PlayGotFish -->

> **Summary.** Performs Blueprint play got fish using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_PlayGotFish();
```

**Target:** a live `UMIAGA_Player_FishingBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_playfishon"></a>
### BP_PlayFishOn


<!-- auto-summary:methods:BP_PlayFishOn -->

> **Summary.** Performs Blueprint play fish on using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_PlayFishOn();
```

**Target:** a live `UMIAGA_Player_FishingBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_playfailed"></a>
### BP_PlayFailed


<!-- auto-summary:methods:BP_PlayFailed -->

> **Summary.** Performs Blueprint play failed using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_PlayFailed();
```

**Target:** a live `UMIAGA_Player_FishingBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_playcatchfish"></a>
### BP_PlayCatchFish


<!-- auto-summary:methods:BP_PlayCatchFish -->

> **Summary.** Performs Blueprint play catch fish using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_PlayCatchFish();
```

**Target:** a live `UMIAGA_Player_FishingBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_playcasthookfailed"></a>
### BP_PlayCastHookFailed


<!-- auto-summary:methods:BP_PlayCastHookFailed -->

> **Summary.** Performs Blueprint play cast hook failed using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_PlayCastHookFailed();
```

**Target:** a live `UMIAGA_Player_FishingBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_playcasthook"></a>
### BP_PlayCastHook


<!-- auto-summary:methods:BP_PlayCastHook -->

> **Summary.** Performs Blueprint play cast hook using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_PlayCastHook();
```

**Target:** a live `UMIAGA_Player_FishingBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onhitwatersurface"></a>
### BP_OnHitWaterSurface


<!-- auto-summary:methods:BP_OnHitWaterSurface -->

> **Summary.** Performs Blueprint on hit water surface using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnHitWaterSurface(const FVector& Point, const FRotator& surfaceRot);
```

**Target:** a live `UMIAGA_Player_FishingBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Point` | Input | `const FVector&` | — |
| `surfaceRot` | Input | `const FRotator&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onexitwatersurface"></a>
### BP_OnExitWaterSurface


<!-- auto-summary:methods:BP_OnExitWaterSurface -->

> **Summary.** Performs Blueprint on exit water surface using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnExitWaterSurface(const FVector& Point, const FRotator& surfaceRot, bool bSuccess);
```

**Target:** a live `UMIAGA_Player_FishingBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Point` | Input | `const FVector&` | — |
| `surfaceRot` | Input | `const FRotator&` | — |
| `bSuccess` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onentrywatersurface"></a>
### BP_OnEntryWaterSurface


<!-- auto-summary:methods:BP_OnEntryWaterSurface -->

> **Summary.** Performs Blueprint on entry water surface using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnEntryWaterSurface(const FVector& EntryPoint, const FRotator& surfaceRot);
```

**Target:** a live `UMIAGA_Player_FishingBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `EntryPoint` | Input | `const FVector&` | — |
| `surfaceRot` | Input | `const FRotator&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onendpiranhasequence"></a>
### BP_OnEndPiranhaSequence


<!-- auto-summary:methods:BP_OnEndPiranhaSequence -->

> **Summary.** Performs Blueprint on end piranha sequence using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnEndPiranhaSequence();
```

**Target:** a live `UMIAGA_Player_FishingBase` instance or a derived instance. Drag from that typed object reference to find the node.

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

**Target:** a live `UMIAGA_Player_FishingBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_movetofishingpoint"></a>
### BP_MoveToFishingPoint


<!-- auto-summary:methods:BP_MoveToFishingPoint -->

> **Summary.** Performs Blueprint move to fishing point using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_MoveToFishingPoint();
```

**Target:** a live `UMIAGA_Player_FishingBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### RefGimmick


<!-- auto-summary:fields:RefGimmick -->

> **Summary.** Reference to the ref gimmick object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAGimmickBase* RefGimmick;
```

Connected types: [AMIAGimmickBase](MIAGimmickBase.md).

### RefFishingArea


<!-- auto-summary:fields:RefFishingArea -->

> **Summary.** Reference to the ref fishing area object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAFishingArea* RefFishingArea;
```

Connected types: [AMIAFishingArea](MIAFishingArea.md).

### RefSpawner


<!-- auto-summary:fields:RefSpawner -->

> **Summary.** Reference to the ref spawner object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAFishSpawn* RefSpawner;
```

Connected types: [AMIAFishSpawn](MIAFishSpawn.md).

### RefFishingRod


<!-- auto-summary:fields:RefFishingRod -->

> **Summary.** Reference to the ref fishing rod object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAHoldingItem_FishingRodBase* RefFishingRod;
```

Connected types: [AMIAHoldingItem_FishingRodBase](MIAHoldingItem_FishingRodBase.md).

### CastPointLocation


<!-- auto-summary:fields:CastPointLocation -->

> **Summary.** Spatial value for cast point location.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector CastPointLocation;
```

### FilletPointLocation


<!-- auto-summary:fields:FilletPointLocation -->

> **Summary.** Spatial value for fillet point location.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector FilletPointLocation;
```

### FishOnGroundActorClass


<!-- auto-summary:fields:FishOnGroundActorClass -->

> **Summary.** Stored fish on ground actor class value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<AActor> FishOnGroundActorClass;
```

### FFB_FishOn


<!-- auto-summary:fields:FFB_FishOn -->

> **Summary.** Reference to the ffb fish on object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UForceFeedbackEffect* FFB_FishOn;
```

### FFB_Fighting


<!-- auto-summary:fields:FFB_Fighting -->

> **Summary.** Reference to the ffb fighting object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UForceFeedbackEffect* FFB_Fighting;
```
