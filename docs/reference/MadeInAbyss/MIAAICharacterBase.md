# AMIAAICharacterBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 236 · C++ access: `public` · callable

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

Header line 239 · C++ access: `public` · callable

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

Header line 242 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 245 · C++ access: `public` · callable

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

Header line 248 · C++ access: `public` · callable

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

Header line 251 · C++ access: `public` · callable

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

Header line 254 · C++ access: `public` · callable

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

Header line 257 · C++ access: `public` · callable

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

Header line 260 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 263 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 266 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 270 · C++ access: `protected` · Blueprint implementation event; callable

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

Header line 273 · C++ access: `protected` · Blueprint implementation event; callable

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

Header line 276 · C++ access: `protected` · Blueprint implementation event; callable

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

Header line 279 · C++ access: `protected` · Blueprint implementation event; callable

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

Header line 282 · C++ access: `protected` · Blueprint implementation event; callable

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

Header line 285 · C++ access: `protected` · Blueprint implementation event; callable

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

Header line 288 · C++ access: `protected` · Blueprint implementation event; callable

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

Header line 291 · C++ access: `protected` · Blueprint implementation event; callable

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

Header line 294 · C++ access: `protected` · Blueprint implementation event; callable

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

Header line 298 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 302 · C++ access: `protected` · Blueprint implementation event; callable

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

Header line 305 · C++ access: `protected` · Blueprint implementation event; callable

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

Header line 308 · C++ access: `protected` · Blueprint implementation event; callable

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

Header line 311 · C++ access: `protected` · Blueprint implementation event; callable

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

Header line 315 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 318 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 321 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 324 · C++ access: `public` · callable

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

Header line 327 · C++ access: `public` · callable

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

Header line 330 · C++ access: `public` · callable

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

Header line 333 · C++ access: `public` · callable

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

Header line 336 · C++ access: `public` · callable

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

Header line 339 · C++ access: `public` · pure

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

Header line 342 · C++ access: `public` · callable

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

Header line 345 · C++ access: `public` · pure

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

Header line 348 · C++ access: `public` · callable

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

Header line 351 · C++ access: `public` · callable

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

Header line 354 · C++ access: `public` · pure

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

Header line 357 · C++ access: `public` · pure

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

Header line 360 · C++ access: `public` · callable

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

Header line 363 · C++ access: `public` · callable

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

Header line 366 · C++ access: `public` · callable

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

Header line 369 · C++ access: `public` · callable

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

Header line 372 · C++ access: `public` · callable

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

Header line 375 · C++ access: `public` · callable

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

Header line 378 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 381 · C++ access: `public` · callable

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

Header line 384 · C++ access: `public` · callable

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

Header line 387 · C++ access: `public` · callable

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

Header line 390 · C++ access: `public` · callable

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

Header line 393 · C++ access: `public` · callable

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

Header line 396 · C++ access: `public` · callable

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

Header line 399 · C++ access: `public` · callable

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

Header line 402 · C++ access: `public` · callable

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

Header line 40 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterVoidDelegate OnSetActionAimFireDelegate;
```

Connected types: [FMIACharacterVoidDelegate](MIACharacterVoidDelegateDelegate.md).

### OnAnimEnededNotifyDelegate

Header line 43 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterVoidDelegate OnAnimEnededNotifyDelegate;
```

Connected types: [FMIACharacterVoidDelegate](MIACharacterVoidDelegateDelegate.md).

### OnMontageCancelNotifyDelegate

Header line 46 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterVoidDelegate OnMontageCancelNotifyDelegate;
```

Connected types: [FMIACharacterVoidDelegate](MIACharacterVoidDelegateDelegate.md).

### BTAsset

Header line 49 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBehaviorTree* BTAsset;
```

### BBAsset

Header line 52 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlackboardData* BBAsset;
```

### IdleWalkRunAsset

Header line 55 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpaceBase* IdleWalkRunAsset;
```

### IdleDashAsset

Header line 58 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpaceBase* IdleDashAsset;
```

### DamageAsset

Header line 61 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<UAnimMontage*> DamageAsset;
```

### NumbnessAsset

Header line 64 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimSequence* NumbnessAsset;
```

### BindAsset

Header line 67 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimSequence* BindAsset;
```

### BindDamageAsset

Header line 70 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* BindDamageAsset;
```

### TrapAsset

Header line 73 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimSequence* TrapAsset;
```

### TrapDamageAsset

Header line 76 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* TrapDamageAsset;
```

### AddtionTags

Header line 79 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayTagContainer AddtionTags;
```

### NavAgentSize

Header line 82 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
ENavMeshAgentEnum NavAgentSize;
```

Connected types: [ENavMeshAgentEnum](ENavMeshAgentEnum.md).

### DefaultWalkSpeed

Header line 85 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DefaultWalkSpeed;
```

### DefaultDashSpeed

Header line 88 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DefaultDashSpeed;
```

### EvadeDistanceScale

Header line 91 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float EvadeDistanceScale;
```

### FlySpeed

Header line 94 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float FlySpeed;
```

### WalkInterp

Header line 97 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float WalkInterp;
```

### DashInterp

Header line 100 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DashInterp;
```

### AttentionPoint

Header line 103 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AttentionPoint;
```

### WalkAimInterp

Header line 106 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float WalkAimInterp;
```

### bOverwriteAxisValue

Header line 109 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bOverwriteAxisValue;
```

### AxisValue

Header line 112 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector2D AxisValue;
```

### bCanKnockback

Header line 115 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bCanKnockback;
```

### bCanBack

Header line 118 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bCanBack;
```

### bSpawnSequence

Header line 121 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
bool bSpawnSequence;
```

### bSetTargetActor

Header line 124 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bSetTargetActor;
```

### bStopAIDuringDamage

Header line 127 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bStopAIDuringDamage;
```

### DamagePlayAllMin

Header line 130 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 DamagePlayAllMin;
```

### DamagePlayAllMax

Header line 133 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 DamagePlayAllMax;
```

### bPhyColsDisableDeath

Header line 136 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bPhyColsDisableDeath;
```

### Airtime

Header line 139 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Airtime;
```

### bIsEnemy

Header line 142 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsEnemy;
```

### AbnormalState

Header line 145 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAAbnormalState* AbnormalState;
```

Connected types: [UMIAAbnormalState](MIAAbnormalState.md).

### OldAbnormalState

Header line 148 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 OldAbnormalState;
```

### bUseGroundingDirection

Header line 151 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bUseGroundingDirection;
```

### DamageThresholdSmall

Header line 154 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DamageThresholdSmall;
```

### DamageThresholdMedium

Header line 157 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DamageThresholdMedium;
```

### DamageAnimIndex

Header line 160 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 DamageAnimIndex;
```

### EventPresetAnim

Header line 163 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<UAnimSequence*> EventPresetAnim;
```

### StandingOffsetY

Header line 166 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float StandingOffsetY;
```

### RefAnimAI

Header line 169 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAAnimAIBase* RefAnimAI;
```

Connected types: [UMIAAnimAIBase](MIAAnimAIBase.md).

### DrawDistanceAlpha

Header line 172 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DrawDistanceAlpha;
```

### AIController

Header line 175 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAAIControllerBase* AIController;
```

Connected types: [AMIAAIControllerBase](MIAAIControllerBase.md).

### HumanBareHandsSet

Header line 178 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAAIHumanBareHandsSet* HumanBareHandsSet;
```

Connected types: [UMIAAIHumanBareHandsSet](MIAAIHumanBareHandsSet.md).

### HumanWeaponSet

Header line 181 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAAIHumanWeaponSet* HumanWeaponSet;
```

Connected types: [UMIAAIHumanWeaponSet](MIAAIHumanWeaponSet.md).

### WeaponID

Header line 184 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 WeaponID;
```

### BulletID

Header line 187 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 BulletID;
```

### bWeaponEquipped

Header line 190 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bWeaponEquipped;
```

### HoldingItemManagerComponent

Header line 193 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAHoldingItemManagerComponent* HoldingItemManagerComponent;
```

Connected types: [UMIAHoldingItemManagerComponent](MIAHoldingItemManagerComponent.md).

### RefWeapon

Header line 196 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAHoldingItemBase* RefWeapon;
```

Connected types: [AMIAHoldingItemBase](MIAHoldingItemBase.md).

### WeaponBP

Header line 200 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UClass* WeaponBP;
```

### BulletBP

Header line 203 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UClass* BulletBP;
```

### BulletInitialSpeed

Header line 206 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float BulletInitialSpeed;
```

### ComboInfo

Header line 210 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FAIComboInfo ComboInfo;
```

Connected types: [FAIComboInfo](AIComboInfo.md).

### AttackTimeMin

Header line 213 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AttackTimeMin;
```

### AttackTimeMax

Header line 216 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AttackTimeMax;
```

### HoldRate

Header line 219 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float HoldRate;
```

### EvadeRate

Header line 222 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float EvadeRate;
```

### BurstCount

Header line 225 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 BurstCount;
```

### SparseRadius

Header line 228 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SparseRadius;
```

### IsPriorityToWeakPoint

Header line 231 · C++ `public` · read/write in Blueprint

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
