# UMIAGA_Player_FishingBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 50 · C++ access: `protected` · callable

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

Header line 53 · C++ access: `protected` · callable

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

Header line 56 · C++ access: `protected` · callable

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

Header line 60 · C++ access: `public` · callable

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

Header line 63 · C++ access: `public` · callable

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

Header line 66 · C++ access: `public` · callable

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

Header line 69 · C++ access: `public` · callable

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

Header line 72 · C++ access: `public` · callable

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

Header line 75 · C++ access: `public` · callable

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

Header line 78 · C++ access: `public` · callable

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

Header line 81 · C++ access: `public` · callable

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

Header line 84 · C++ access: `public` · pure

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

Header line 87 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 90 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 93 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 96 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 99 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 102 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 105 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 108 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 111 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 114 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 117 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 120 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 123 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 20 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAGimmickBase* RefGimmick;
```

Connected types: [AMIAGimmickBase](MIAGimmickBase.md).

### RefFishingArea

Header line 23 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAFishingArea* RefFishingArea;
```

Connected types: [AMIAFishingArea](MIAFishingArea.md).

### RefSpawner

Header line 26 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAFishSpawn* RefSpawner;
```

Connected types: [AMIAFishSpawn](MIAFishSpawn.md).

### RefFishingRod

Header line 29 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAHoldingItem_FishingRodBase* RefFishingRod;
```

Connected types: [AMIAHoldingItem_FishingRodBase](MIAHoldingItem_FishingRodBase.md).

### CastPointLocation

Header line 32 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector CastPointLocation;
```

### FilletPointLocation

Header line 35 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector FilletPointLocation;
```

### FishOnGroundActorClass

Header line 38 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<AActor> FishOnGroundActorClass;
```

### FFB_FishOn

Header line 41 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UForceFeedbackEffect* FFB_FishOn;
```

### FFB_Fighting

Header line 44 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UForceFeedbackEffect* FFB_Fighting;
```
