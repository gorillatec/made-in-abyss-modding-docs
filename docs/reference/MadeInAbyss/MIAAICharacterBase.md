# AMIAAICharacterBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared artificial intelligence character behavior and data; extends character base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAAICharacterBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAAICharacterBase : public AMIACharacterBase, public IMIARangedAttackInterface, public IMIAHoldingItemInterface, public IMIASeekerInterface
```

## Inheritance and interfaces

- [AMIACharacterBase](MIACharacterBase.md)
- [IMIARangedAttackInterface](MIARangedAttackInterface.md)
- [IMIAHoldingItemInterface](MIAHoldingItemInterface.md)
- [IMIASeekerInterface](MIASeekerInterface.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [WeaponEquip](#fn-weaponequip) | callable |
| [StopAI](#fn-stopai) | callable |
| [ShowCaution](#fn-showcaution) | Blueprint implementation event; callable |
| [SetSpawnSequence](#fn-setspawnsequence) | callable |
| [SetMoveSpeed](#fn-setmovespeed) | callable |
| [SetGhostLocation](#fn-setghostlocation) | callable |
| [SetAlpha](#fn-setalpha) | callable |
| [RestartAI](#fn-restartai) | callable |
| [PlayAnim](#fn-playanim) | Blueprint implementation event; callable |
| [OnNotifyRedPoison](#fn-onnotifyredpoison) | Blueprint implementation event; callable |
| [OnNotifyNumbness](#fn-onnotifynumbness) | Blueprint implementation event; callable |
| [OnNotifyMovingTick](#fn-onnotifymovingtick) | Blueprint implementation event; callable |
| [OnNotifyMovingEnd](#fn-onnotifymovingend) | Blueprint implementation event; callable |
| [OnNotifyMovingBegin](#fn-onnotifymovingbegin) | Blueprint implementation event; callable |
| [OnNotifyMontageNockEnd](#fn-onnotifymontagenockend) | Blueprint implementation event; callable |
| [OnNotifyMontageNockBegin](#fn-onnotifymontagenockbegin) | Blueprint implementation event; callable |
| [OnNotifyMontageCancel](#fn-onnotifymontagecancel) | Blueprint implementation event; callable |
| [OnNotifyJumpingTick](#fn-onnotifyjumpingtick) | Blueprint implementation event; callable |
| [OnNotifyJumpingEnd](#fn-onnotifyjumpingend) | Blueprint implementation event; callable |
| [OnNotifyJumpingBegin](#fn-onnotifyjumpingbegin) | Blueprint implementation event; callable |
| [OnNotifyBluePoison](#fn-onnotifybluepoison) | Blueprint implementation event; callable |
| [OnNotifyAimingTick](#fn-onnotifyaimingtick) | Blueprint implementation event; callable |
| [OnNotifyAimingEnd](#fn-onnotifyaimingend) | Blueprint implementation event; callable |
| [OnNotifyAimingBegin](#fn-onnotifyaimingbegin) | Blueprint implementation event; callable |
| [OnNotifyAimFireBegin](#fn-onnotifyaimfirebegin) | Blueprint implementation event; callable |
| [OnFallingStart](#fn-onfallingstart) | Blueprint implementation event; callable |
| [OnFallingEnd](#fn-onfallingend) | Blueprint implementation event; callable |
| [OnDeaded](#fn-ondeaded) | Blueprint implementation event; callable |
| [OnAbnormalStateChangeState](#fn-onabnormalstatechangestate) | callable |
| [MoveStopAndReset](#fn-movestopandreset) | callable |
| [IsAlive](#fn-isalive) | callable |
| [InstantDeath](#fn-instantdeath) | callable |
| [GetStandupMontage](#fn-getstandupmontage) | callable |
| [GetOptimalShootingDistance](#fn-getoptimalshootingdistance) | pure |
| [GetMovingLendth](#fn-getmovinglendth) | callable |
| [GetLandMontage](#fn-getlandmontage) | pure |
| [GetKnockDownMontage](#fn-getknockdownmontage) | callable |
| [GetGroundingDirection](#fn-getgroundingdirection) | callable |
| [GetForwardLocation](#fn-getforwardlocation) | pure |
| [GetFallMontage](#fn-getfallmontage) | pure |
| [GetEvadeMontage](#fn-getevademontage) | callable |
| [GetDamageMontageAndSection](#fn-getdamagemontageandsection) | callable |
| [GetComboMontage](#fn-getcombomontage) | callable |
| [ForceShow](#fn-forceshow) | callable |
| [FindTargetInCone](#fn-findtargetincone) | callable |
| [FindCircledLocation](#fn-findcircledlocation) | callable |
| [EventRestartAI](#fn-eventrestartai) | Blueprint implementation event; callable |
| [CopyAppearance](#fn-copyappearance) | callable |
| [ComboStart](#fn-combostart) | callable |
| [ComboNext](#fn-combonext) | callable |
| [ComboForwardMove](#fn-comboforwardmove) | callable |
| [ComboEnd](#fn-comboend) | callable |
| [CheckNavMeshMove](#fn-checknavmeshmove) | callable |
| [CheckForwardChargeToTarget](#fn-checkforwardchargetotarget) | callable |
| [ChangeMoveSpeed](#fn-changemovespeed) | callable |

<a id="fn-weaponequip"></a>
### WeaponEquip


<!-- auto-summary:methods:WeaponEquip -->

> **Summary.** Handles weapon equip.

```cpp
UFUNCTION(BlueprintCallable)
UAnimMontage* WeaponEquip(bool bEquip, bool bWithMotion);
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bEquip` | Input | `bool` | — |
| `bWithMotion` | Input | `bool` | — |
| Return value | Output | `UAnimMontage*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-stopai"></a>
### StopAI


<!-- auto-summary:methods:StopAI -->

> **Summary.** Stops artificial intelligence.

```cpp
UFUNCTION(BlueprintCallable)
void StopAI();
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-showcaution"></a>
### ShowCaution


<!-- auto-summary:methods:ShowCaution -->

> **Summary.** Shows caution in the current view.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void ShowCaution(const EMIACautionEnum Type, const bool bShowButton, const EButtonIconId IconId);
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Type` | Input | `const EMIACautionEnum` | [EMIACautionEnum](EMIACautionEnum.md) |
| `bShowButton` | Input | `const bool` | — |
| `IconId` | Input | `const EButtonIconId` | [EButtonIconId](EButtonIconId.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setspawnsequence"></a>
### SetSpawnSequence


<!-- auto-summary:methods:SetSpawnSequence -->

> **Summary.** Changes the spawn-sequence flag and stops AI when the sequence starts.

```cpp
UFUNCTION(BlueprintCallable)
void SetSpawnSequence(bool bFlag);
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bFlag` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setmovespeed"></a>
### SetMoveSpeed


<!-- auto-summary:methods:SetMoveSpeed -->

> **Summary.** Sets move speed.

```cpp
UFUNCTION(BlueprintCallable)
void SetMoveSpeed(const float Speed);
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Speed` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setghostlocation"></a>
### SetGhostLocation


<!-- auto-summary:methods:SetGhostLocation -->

> **Summary.** Sets ghost location.

```cpp
UFUNCTION(BlueprintCallable)
void SetGhostLocation();
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setalpha"></a>
### SetAlpha


<!-- auto-summary:methods:SetAlpha -->

> **Summary.** Applies spawn-sequence and draw-distance transparency to the component.

```cpp
UFUNCTION(BlueprintCallable)
void SetAlpha(const float Alpha);
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Alpha` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-restartai"></a>
### RestartAI


<!-- auto-summary:methods:RestartAI -->

> **Summary.** Handles restart artificial intelligence.

```cpp
UFUNCTION(BlueprintCallable)
void RestartAI();
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playanim"></a>
### PlayAnim


<!-- auto-summary:methods:PlayAnim -->

> **Summary.** Starts anim playback or behavior.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void PlayAnim(const int32 AnimNo, const float BlendTime, const bool bLoop);
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `AnimNo` | Input | `const int32` | — |
| `BlendTime` | Input | `const float` | — |
| `bLoop` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onnotifyredpoison"></a>
### OnNotifyRedPoison


<!-- auto-summary:methods:OnNotifyRedPoison -->

> **Summary.** Handles the notify red poison event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnNotifyRedPoison(bool bStart);
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bStart` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onnotifynumbness"></a>
### OnNotifyNumbness


<!-- auto-summary:methods:OnNotifyNumbness -->

> **Summary.** Handles the notify numbness event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnNotifyNumbness(bool bStart);
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bStart` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onnotifymovingtick"></a>
### OnNotifyMovingTick


<!-- auto-summary:methods:OnNotifyMovingTick -->

> **Summary.** Handles the notify moving tick event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnNotifyMovingTick(float deltaTime);
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onnotifymovingend"></a>
### OnNotifyMovingEnd


<!-- auto-summary:methods:OnNotifyMovingEnd -->

> **Summary.** Handles the notify moving end event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnNotifyMovingEnd();
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onnotifymovingbegin"></a>
### OnNotifyMovingBegin


<!-- auto-summary:methods:OnNotifyMovingBegin -->

> **Summary.** Handles the notify moving begin event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnNotifyMovingBegin(float TotalDuration);
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TotalDuration` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onnotifymontagenockend"></a>
### OnNotifyMontageNockEnd


<!-- auto-summary:methods:OnNotifyMontageNockEnd -->

> **Summary.** Handles the notify montage nock end event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnNotifyMontageNockEnd();
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onnotifymontagenockbegin"></a>
### OnNotifyMontageNockBegin


<!-- auto-summary:methods:OnNotifyMontageNockBegin -->

> **Summary.** Handles the notify montage nock begin event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnNotifyMontageNockBegin();
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onnotifymontagecancel"></a>
### OnNotifyMontageCancel


<!-- auto-summary:methods:OnNotifyMontageCancel -->

> **Summary.** Handles the notify montage cancel event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnNotifyMontageCancel();
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onnotifyjumpingtick"></a>
### OnNotifyJumpingTick


<!-- auto-summary:methods:OnNotifyJumpingTick -->

> **Summary.** Handles the notify jumping tick event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnNotifyJumpingTick(float deltaTime);
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onnotifyjumpingend"></a>
### OnNotifyJumpingEnd


<!-- auto-summary:methods:OnNotifyJumpingEnd -->

> **Summary.** Handles the notify jumping end event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnNotifyJumpingEnd();
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onnotifyjumpingbegin"></a>
### OnNotifyJumpingBegin


<!-- auto-summary:methods:OnNotifyJumpingBegin -->

> **Summary.** Handles the notify jumping begin event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnNotifyJumpingBegin(float TotalDuration);
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TotalDuration` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onnotifybluepoison"></a>
### OnNotifyBluePoison


<!-- auto-summary:methods:OnNotifyBluePoison -->

> **Summary.** Handles the notify blue poison event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnNotifyBluePoison(bool bStart);
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bStart` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onnotifyaimingtick"></a>
### OnNotifyAimingTick


<!-- auto-summary:methods:OnNotifyAimingTick -->

> **Summary.** Handles the notify aiming tick event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnNotifyAimingTick(float deltaTime);
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onnotifyaimingend"></a>
### OnNotifyAimingEnd


<!-- auto-summary:methods:OnNotifyAimingEnd -->

> **Summary.** Handles the notify aiming end event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnNotifyAimingEnd();
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onnotifyaimingbegin"></a>
### OnNotifyAimingBegin


<!-- auto-summary:methods:OnNotifyAimingBegin -->

> **Summary.** Handles the notify aiming begin event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnNotifyAimingBegin(float TotalDuration);
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TotalDuration` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onnotifyaimfirebegin"></a>
### OnNotifyAimFireBegin


<!-- auto-summary:methods:OnNotifyAimFireBegin -->

> **Summary.** Handles the notify aim fire begin event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnNotifyAimFireBegin();
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onfallingstart"></a>
### OnFallingStart


<!-- auto-summary:methods:OnFallingStart -->

> **Summary.** Handles the falling start event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnFallingStart();
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onfallingend"></a>
### OnFallingEnd


<!-- auto-summary:methods:OnFallingEnd -->

> **Summary.** Handles the falling end event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnFallingEnd();
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ondeaded"></a>
### OnDeaded


<!-- auto-summary:methods:OnDeaded -->

> **Summary.** Handles the deaded event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnDeaded();
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onabnormalstatechangestate"></a>
### OnAbnormalStateChangeState


<!-- auto-summary:methods:OnAbnormalStateChangeState -->

> **Summary.** Dispatch red before blue on changed bits.

```cpp
UFUNCTION(BlueprintCallable)
void OnAbnormalStateChangeState();
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-movestopandreset"></a>
### MoveStopAndReset


<!-- auto-summary:methods:MoveStopAndReset -->

> **Summary.** Moves stop and reset.

```cpp
UFUNCTION(BlueprintCallable)
void MoveStopAndReset();
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isalive"></a>
### IsAlive


<!-- auto-summary:methods:IsAlive -->

> **Summary.** Checks whether the character is alive based on its dead state.

```cpp
UFUNCTION(BlueprintCallable)
void IsAlive(EMIABoolEnum& OutPin);
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OutPin` | Output reference | `EMIABoolEnum&` | [EMIABoolEnum](EMIABoolEnum.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-instantdeath"></a>
### InstantDeath


<!-- auto-summary:methods:InstantDeath -->

> **Summary.** Sets health to zero and stops character AI.

```cpp
UFUNCTION(BlueprintCallable)
void InstantDeath();
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getstandupmontage"></a>
### GetStandupMontage


<!-- auto-summary:methods:GetStandupMontage -->

> **Summary.** Returns nullptr.

```cpp
UFUNCTION(BlueprintCallable)
UAnimMontage* GetStandupMontage();
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `UAnimMontage*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getoptimalshootingdistance"></a>
### GetOptimalShootingDistance


<!-- auto-summary:methods:GetOptimalShootingDistance -->

> **Summary.** Writes the outer.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetOptimalShootingDistance();
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmovinglendth"></a>
### GetMovingLendth


<!-- auto-summary:methods:GetMovingLendth -->

> **Summary.** Returns moving lendth.

```cpp
UFUNCTION(BlueprintCallable)
float GetMovingLendth();
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getlandmontage"></a>
### GetLandMontage


<!-- auto-summary:methods:GetLandMontage -->

> **Summary.** Returns land montage.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
UAnimMontage* GetLandMontage();
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `UAnimMontage*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getknockdownmontage"></a>
### GetKnockDownMontage


<!-- auto-summary:methods:GetKnockDownMontage -->

> **Summary.** Returns nullptr.

```cpp
UFUNCTION(BlueprintCallable)
UAnimMontage* GetKnockDownMontage();
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `UAnimMontage*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getgroundingdirection"></a>
### GetGroundingDirection


<!-- auto-summary:methods:GetGroundingDirection -->

> **Summary.** Four channel 15 vertical traces in actor yaw order.

```cpp
UFUNCTION(BlueprintCallable)
bool GetGroundingDirection(FRotator& Direction);
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Direction` | Output reference | `FRotator&` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getforwardlocation"></a>
### GetForwardLocation


<!-- auto-summary:methods:GetForwardLocation -->

> **Summary.** Returns forward location.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FVector GetForwardLocation(float Distance);
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Distance` | Input | `float` | — |
| Return value | Output | `FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getfallmontage"></a>
### GetFallMontage


<!-- auto-summary:methods:GetFallMontage -->

> **Summary.** Returns the equipped weapon or bare-hand fall montage.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
UAnimMontage* GetFallMontage();
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `UAnimMontage*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getevademontage"></a>
### GetEvadeMontage


<!-- auto-summary:methods:GetEvadeMontage -->

> **Summary.** Writes the out montage, out montage, out montage.

```cpp
UFUNCTION(BlueprintCallable)
void GetEvadeMontage(EMIAErrorCodeEnum& OutPin, const FVector EvadeDir, UAnimMontage*& OutMontage);
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OutPin` | Output reference | `EMIAErrorCodeEnum&` | [EMIAErrorCodeEnum](EMIAErrorCodeEnum.md) |
| `EvadeDir` | Input | `const FVector` | — |
| `OutMontage` | Output reference | `UAnimMontage*&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getdamagemontageandsection"></a>
### GetDamageMontageAndSection


<!-- auto-summary:methods:GetDamageMontageAndSection -->

> **Summary.** Writes the result pin, out montage, index.

```cpp
UFUNCTION(BlueprintCallable)
void GetDamageMontageAndSection(EMIAErrorCodeEnum& OutPin, UAnimMontage*& OutMontage, FName& OutSection);
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OutPin` | Output reference | `EMIAErrorCodeEnum&` | [EMIAErrorCodeEnum](EMIAErrorCodeEnum.md) |
| `OutMontage` | Output reference | `UAnimMontage*&` | — |
| `OutSection` | Output reference | `FName&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcombomontage"></a>
### GetComboMontage


<!-- auto-summary:methods:GetComboMontage -->

> **Summary.** Returns combo montage.

```cpp
UFUNCTION(BlueprintCallable)
UAnimMontage* GetComboMontage();
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `UAnimMontage*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-forceshow"></a>
### ForceShow


<!-- auto-summary:methods:ForceShow -->

> **Summary.** Handles force show.

```cpp
UFUNCTION(BlueprintCallable)
void ForceShow();
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-findtargetincone"></a>
### FindTargetInCone


<!-- auto-summary:methods:FindTargetInCone -->

> **Summary.** Finds target in cone.

```cpp
UFUNCTION(BlueprintCallable)
void FindTargetInCone(const TSubclassOf<AActor> ActorClass, const FGameplayTagContainer TagContainer, float DistanceMin, float DistanceMax, float HalfAngle, const FName& KeyName);
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ActorClass` | Input | `const TSubclassOf<AActor>` | — |
| `TagContainer` | Input | `const FGameplayTagContainer` | — |
| `DistanceMin` | Input | `float` | — |
| `DistanceMax` | Input | `float` | — |
| `HalfAngle` | Input | `float` | — |
| `KeyName` | Input | `const FName&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-findcircledlocation"></a>
### FindCircledLocation


<!-- auto-summary:methods:FindCircledLocation -->

> **Summary.** Finds circled location.

```cpp
UFUNCTION(BlueprintCallable)
FVector FindCircledLocation(EMIAErrorCodeEnum& OutPin, const FVector Center, const float RadiusMin, const float RadiusMax);
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OutPin` | Output reference | `EMIAErrorCodeEnum&` | [EMIAErrorCodeEnum](EMIAErrorCodeEnum.md) |
| `Center` | Input | `const FVector` | — |
| `RadiusMin` | Input | `const float` | — |
| `RadiusMax` | Input | `const float` | — |
| Return value | Output | `FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-eventrestartai"></a>
### EventRestartAI


<!-- auto-summary:methods:EventRestartAI -->

> **Summary.** Handles the restart artificial intelligence event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void EventRestartAI();
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-copyappearance"></a>
### CopyAppearance


<!-- auto-summary:methods:CopyAppearance -->

> **Summary.** Uses the recovered mesh-copy service and refreshes AI animation references.

```cpp
UFUNCTION(BlueprintCallable)
void CopyAppearance(AActor* Src);
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Src` | Input | `AActor*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-combostart"></a>
### ComboStart


<!-- auto-summary:methods:ComboStart -->

> **Summary.** Handles combo start.

```cpp
UFUNCTION(BlueprintCallable)
float ComboStart(const int32 InComboNo, AActor* Target);
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InComboNo` | Input | `const int32` | — |
| `Target` | Input | `AActor*` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-combonext"></a>
### ComboNext


<!-- auto-summary:methods:ComboNext -->

> **Summary.** Handles combo next.

```cpp
UFUNCTION(BlueprintCallable)
void ComboNext(EMIAErrorCodeEnum& OutPin);
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OutPin` | Output reference | `EMIAErrorCodeEnum&` | [EMIAErrorCodeEnum](EMIAErrorCodeEnum.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-comboforwardmove"></a>
### ComboForwardMove


<!-- auto-summary:methods:ComboForwardMove -->

> **Summary.** Handles combo forward move.

```cpp
UFUNCTION(BlueprintCallable)
void ComboForwardMove(float deltaTime, const AMIACharacterBase* Target, EMIAAIChargeCheckEnum& OutPin);
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `float` | — |
| `Target` | Input | `const AMIACharacterBase*` | [AMIACharacterBase](MIACharacterBase.md) |
| `OutPin` | Output reference | `EMIAAIChargeCheckEnum&` | [EMIAAIChargeCheckEnum](EMIAAIChargeCheckEnum.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-comboend"></a>
### ComboEnd


<!-- auto-summary:methods:ComboEnd -->

> **Summary.** Handles combo end.

```cpp
UFUNCTION(BlueprintCallable)
void ComboEnd();
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-checknavmeshmove"></a>
### CheckNavMeshMove


<!-- auto-summary:methods:CheckNavMeshMove -->

> **Summary.** Returns the number of path points when the endpoint falls within the XY tolerance.

```cpp
UFUNCTION(BlueprintCallable)
int32 CheckNavMeshMove(const FVector InStart, const FVector InGoal, FVector& OutGoalPoint, const float AcceptableRadius);
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InStart` | Input | `const FVector` | — |
| `InGoal` | Input | `const FVector` | — |
| `OutGoalPoint` | Output reference | `FVector&` | — |
| `AcceptableRadius` | Input | `const float` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-checkforwardchargetotarget"></a>
### CheckForwardChargeToTarget


<!-- auto-summary:methods:CheckForwardChargeToTarget -->

> **Summary.** Checks forward charge to target.

```cpp
UFUNCTION(BlueprintCallable)
void CheckForwardChargeToTarget(AMIACharacterBase* Target, EMIAAIChargeCheckEnum& OutPin);
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Target` | Input | `AMIACharacterBase*` | [AMIACharacterBase](MIACharacterBase.md) |
| `OutPin` | Output reference | `EMIAAIChargeCheckEnum&` | [EMIAAIChargeCheckEnum](EMIAAIChargeCheckEnum.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-changemovespeed"></a>
### ChangeMoveSpeed


<!-- auto-summary:methods:ChangeMoveSpeed -->

> **Summary.** Changes move speed.

```cpp
UFUNCTION(BlueprintCallable)
void ChangeMoveSpeed(bool bDash);
```

**Target:** a live `AMIAAICharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bDash` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### OnSetActionAimFireDelegate


<!-- auto-summary:fields:OnSetActionAimFireDelegate -->

> **Summary.** Callback invoked when set action aim fire delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterVoidDelegate OnSetActionAimFireDelegate;
```

Connected types: [FMIACharacterVoidDelegate](MIACharacterVoidDelegateDelegate.md).

### OnAnimEnededNotifyDelegate


<!-- auto-summary:fields:OnAnimEnededNotifyDelegate -->

> **Summary.** Callback invoked when anim eneded notify delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterVoidDelegate OnAnimEnededNotifyDelegate;
```

Connected types: [FMIACharacterVoidDelegate](MIACharacterVoidDelegateDelegate.md).

### OnMontageCancelNotifyDelegate


<!-- auto-summary:fields:OnMontageCancelNotifyDelegate -->

> **Summary.** Callback invoked when montage cancel notify delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterVoidDelegate OnMontageCancelNotifyDelegate;
```

Connected types: [FMIACharacterVoidDelegate](MIACharacterVoidDelegateDelegate.md).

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

### IdleWalkRunAsset


<!-- auto-summary:fields:IdleWalkRunAsset -->

> **Summary.** Reference to the idle walk run asset object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpaceBase* IdleWalkRunAsset;
```

### IdleDashAsset


<!-- auto-summary:fields:IdleDashAsset -->

> **Summary.** Reference to the idle dash asset object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpaceBase* IdleDashAsset;
```

### DamageAsset


<!-- auto-summary:fields:DamageAsset -->

> **Summary.** Collection of damage asset values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<UAnimMontage*> DamageAsset;
```

### NumbnessAsset


<!-- auto-summary:fields:NumbnessAsset -->

> **Summary.** Reference to the numbness asset object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimSequence* NumbnessAsset;
```

### BindAsset


<!-- auto-summary:fields:BindAsset -->

> **Summary.** Reference to the bind asset object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimSequence* BindAsset;
```

### BindDamageAsset


<!-- auto-summary:fields:BindDamageAsset -->

> **Summary.** Reference to the bind damage asset object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* BindDamageAsset;
```

### TrapAsset


<!-- auto-summary:fields:TrapAsset -->

> **Summary.** Reference to the trap asset object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimSequence* TrapAsset;
```

### TrapDamageAsset


<!-- auto-summary:fields:TrapDamageAsset -->

> **Summary.** Reference to the trap damage asset object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* TrapDamageAsset;
```

### AddtionTags


<!-- auto-summary:fields:AddtionTags -->

> **Summary.** Gameplay tag for addtion tags.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayTagContainer AddtionTags;
```

### NavAgentSize


<!-- auto-summary:fields:NavAgentSize -->

> **Summary.** Number or size of nav agent size.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
ENavMeshAgentEnum NavAgentSize;
```

Connected types: [ENavMeshAgentEnum](ENavMeshAgentEnum.md).

### DefaultWalkSpeed


<!-- auto-summary:fields:DefaultWalkSpeed -->

> **Summary.** Rate or multiplier for default walk speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DefaultWalkSpeed;
```

### DefaultDashSpeed


<!-- auto-summary:fields:DefaultDashSpeed -->

> **Summary.** Rate or multiplier for default dash speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DefaultDashSpeed;
```

### EvadeDistanceScale


<!-- auto-summary:fields:EvadeDistanceScale -->

> **Summary.** Rate or multiplier for evade distance scale.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float EvadeDistanceScale;
```

### FlySpeed


<!-- auto-summary:fields:FlySpeed -->

> **Summary.** Rate or multiplier for fly speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float FlySpeed;
```

### WalkInterp


<!-- auto-summary:fields:WalkInterp -->

> **Summary.** Numeric value for walk interp.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float WalkInterp;
```

### DashInterp


<!-- auto-summary:fields:DashInterp -->

> **Summary.** Numeric value for dash interp.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DashInterp;
```

### AttentionPoint


<!-- auto-summary:fields:AttentionPoint -->

> **Summary.** Numeric value for attention point.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AttentionPoint;
```

### WalkAimInterp


<!-- auto-summary:fields:WalkAimInterp -->

> **Summary.** Numeric value for walk aim interp.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float WalkAimInterp;
```

### bOverwriteAxisValue


<!-- auto-summary:fields:bOverwriteAxisValue -->

> **Summary.** Boolean flag for overwrite axis value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bOverwriteAxisValue;
```

### AxisValue


<!-- auto-summary:fields:AxisValue -->

> **Summary.** Vector value for axis value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector2D AxisValue;
```

### bCanKnockback


<!-- auto-summary:fields:bCanKnockback -->

> **Summary.** Indicates whether knockback is allowed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bCanKnockback;
```

### bCanBack


<!-- auto-summary:fields:bCanBack -->

> **Summary.** Indicates whether back is allowed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bCanBack;
```

### bSpawnSequence


<!-- auto-summary:fields:bSpawnSequence -->

> **Summary.** Boolean flag for spawn sequence.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
bool bSpawnSequence;
```

### bSetTargetActor


<!-- auto-summary:fields:bSetTargetActor -->

> **Summary.** Boolean flag for set target actor.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bSetTargetActor;
```

### bStopAIDuringDamage


<!-- auto-summary:fields:bStopAIDuringDamage -->

> **Summary.** Boolean flag for stop artificial intelligence during damage.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bStopAIDuringDamage;
```

### DamagePlayAllMin


<!-- auto-summary:fields:DamagePlayAllMin -->

> **Summary.** Numeric value for damage play all min.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 DamagePlayAllMin;
```

### DamagePlayAllMax


<!-- auto-summary:fields:DamagePlayAllMax -->

> **Summary.** Numeric value for damage play all max.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 DamagePlayAllMax;
```

### bPhyColsDisableDeath


<!-- auto-summary:fields:bPhyColsDisableDeath -->

> **Summary.** Boolean flag for phy cols disable death.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bPhyColsDisableDeath;
```

### Airtime


<!-- auto-summary:fields:Airtime -->

> **Summary.** Numeric value for airtime.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Airtime;
```

### bIsEnemy


<!-- auto-summary:fields:bIsEnemy -->

> **Summary.** Indicates whether the object is marked enemy.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsEnemy;
```

### AbnormalState


<!-- auto-summary:fields:AbnormalState -->

> **Summary.** Reference to the abnormal state object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAAbnormalState* AbnormalState;
```

Connected types: [UMIAAbnormalState](MIAAbnormalState.md).

### OldAbnormalState


<!-- auto-summary:fields:OldAbnormalState -->

> **Summary.** Numeric value for old abnormal state.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 OldAbnormalState;
```

### bUseGroundingDirection


<!-- auto-summary:fields:bUseGroundingDirection -->

> **Summary.** Controls whether grounding direction is used.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bUseGroundingDirection;
```

### DamageThresholdSmall


<!-- auto-summary:fields:DamageThresholdSmall -->

> **Summary.** Numeric value for damage threshold small.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DamageThresholdSmall;
```

### DamageThresholdMedium


<!-- auto-summary:fields:DamageThresholdMedium -->

> **Summary.** Numeric value for damage threshold medium.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DamageThresholdMedium;
```

### DamageAnimIndex


<!-- auto-summary:fields:DamageAnimIndex -->

> **Summary.** Position of damage anim in its collection.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 DamageAnimIndex;
```

### EventPresetAnim


<!-- auto-summary:fields:EventPresetAnim -->

> **Summary.** Collection of event preset anim values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<UAnimSequence*> EventPresetAnim;
```

### StandingOffsetY


<!-- auto-summary:fields:StandingOffsetY -->

> **Summary.** Numeric value for standing offset y.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float StandingOffsetY;
```

### RefAnimAI


<!-- auto-summary:fields:RefAnimAI -->

> **Summary.** Reference to the ref anim artificial intelligence object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAAnimAIBase* RefAnimAI;
```

Connected types: [UMIAAnimAIBase](MIAAnimAIBase.md).

### DrawDistanceAlpha


<!-- auto-summary:fields:DrawDistanceAlpha -->

> **Summary.** Numeric value for draw distance alpha.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DrawDistanceAlpha;
```

### AIController


<!-- auto-summary:fields:AIController -->

> **Summary.** Reference to the artificial intelligence controller object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAAIControllerBase* AIController;
```

Connected types: [AMIAAIControllerBase](MIAAIControllerBase.md).

### HumanBareHandsSet


<!-- auto-summary:fields:HumanBareHandsSet -->

> **Summary.** Reference to the human bare hands set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAAIHumanBareHandsSet* HumanBareHandsSet;
```

Connected types: [UMIAAIHumanBareHandsSet](MIAAIHumanBareHandsSet.md).

### HumanWeaponSet


<!-- auto-summary:fields:HumanWeaponSet -->

> **Summary.** Reference to the human weapon set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAAIHumanWeaponSet* HumanWeaponSet;
```

Connected types: [UMIAAIHumanWeaponSet](MIAAIHumanWeaponSet.md).

### WeaponID


<!-- auto-summary:fields:WeaponID -->

> **Summary.** Identifier for weapon.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 WeaponID;
```

### BulletID


<!-- auto-summary:fields:BulletID -->

> **Summary.** Identifier for bullet.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 BulletID;
```

### bWeaponEquipped


<!-- auto-summary:fields:bWeaponEquipped -->

> **Summary.** Boolean flag for weapon equipped.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bWeaponEquipped;
```

### HoldingItemManagerComponent


<!-- auto-summary:fields:HoldingItemManagerComponent -->

> **Summary.** Reference to the holding item manager component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAHoldingItemManagerComponent* HoldingItemManagerComponent;
```

Connected types: [UMIAHoldingItemManagerComponent](MIAHoldingItemManagerComponent.md).

### RefWeapon


<!-- auto-summary:fields:RefWeapon -->

> **Summary.** Reference to the ref weapon object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAHoldingItemBase* RefWeapon;
```

Connected types: [AMIAHoldingItemBase](MIAHoldingItemBase.md).

### WeaponBP


<!-- auto-summary:fields:WeaponBP -->

> **Summary.** Reference to the weapon Blueprint object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UClass* WeaponBP;
```

### BulletBP


<!-- auto-summary:fields:BulletBP -->

> **Summary.** Reference to the bullet Blueprint object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UClass* BulletBP;
```

### BulletInitialSpeed


<!-- auto-summary:fields:BulletInitialSpeed -->

> **Summary.** Rate or multiplier for bullet initial speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float BulletInitialSpeed;
```

### ComboInfo


<!-- auto-summary:fields:ComboInfo -->

> **Summary.** Stored combo information value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FAIComboInfo ComboInfo;
```

Connected types: [FAIComboInfo](AIComboInfo.md).

### AttackTimeMin


<!-- auto-summary:fields:AttackTimeMin -->

> **Summary.** Numeric value for attack time min.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AttackTimeMin;
```

### AttackTimeMax


<!-- auto-summary:fields:AttackTimeMax -->

> **Summary.** Numeric value for attack time max.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AttackTimeMax;
```

### HoldRate


<!-- auto-summary:fields:HoldRate -->

> **Summary.** Rate or multiplier for hold rate.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float HoldRate;
```

### EvadeRate


<!-- auto-summary:fields:EvadeRate -->

> **Summary.** Rate or multiplier for evade rate.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float EvadeRate;
```

### BurstCount


<!-- auto-summary:fields:BurstCount -->

> **Summary.** Number of burst.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 BurstCount;
```

### SparseRadius


<!-- auto-summary:fields:SparseRadius -->

> **Summary.** Spatial limit or size for sparse radius.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SparseRadius;
```

### IsPriorityToWeakPoint


<!-- auto-summary:fields:IsPriorityToWeakPoint -->

> **Summary.** Boolean value for is priority to weak point.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool IsPriorityToWeakPoint;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAAIControllerBase](MIAAIControllerBase.md) | property | `OwnerPawn` |
| [AMIAAISupporterBase](MIAAISupporterBase.md) | inherits | parent / interface |
| [AMIAEnemyBase](MIAEnemyBase.md) | inherits | parent / interface |
| [UMIAAnimAIBase](MIAAnimAIBase.md) | property | `OwningCharacter` |
