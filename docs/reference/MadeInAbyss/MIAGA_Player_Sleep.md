# UMIAGA_Player_Sleep

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines ga player sleep gameplay or editor data and behavior; extends ga player base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_Sleep">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_Sleep : public UMIAGA_PlayerBase, public IMIAApplyCurveInterface
```

## Inheritance and interfaces

- [UMIAGA_PlayerBase](MIAGA_PlayerBase.md)
- [IMIAApplyCurveInterface](MIAApplyCurveInterface.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SleepingUI_OnFinishedInOut](#fn-sleepingui_onfinishedinout) | callable |
| [OnTick](#fn-ontick) | callable |
| [OnPlayMontageFailed](#fn-onplaymontagefailed) | callable |
| [OnPlayMontageCompleted](#fn-onplaymontagecompleted) | callable |
| [OnExpiredResetWeatherWait](#fn-onexpiredresetweatherwait) | callable |
| [OnExpiredFadeOutWait](#fn-onexpiredfadeoutwait) | callable |
| [BP_SleepingUI_AnimOut](#fn-bp_sleepingui_animout) | Blueprint implementation event; callable |
| [BP_SleepingUI_AnimIn](#fn-bp_sleepingui_animin) | Blueprint implementation event; callable |

<a id="fn-sleepingui_onfinishedinout"></a>
### SleepingUI_OnFinishedInOut


<!-- auto-summary:methods:SleepingUI_OnFinishedInOut -->

> **Summary.** Has no local gameplay work; the reviewed native body only releases its value arguments.

```cpp
UFUNCTION(BlueprintCallable)
void SleepingUI_OnFinishedInOut(bool bOut);
```

**Target:** a live `UMIAGA_Player_Sleep` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bOut` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ontick"></a>
### OnTick


<!-- auto-summary:methods:OnTick -->

> **Summary.** Four 50-unit traces and the previous average on a miss.

```cpp
UFUNCTION(BlueprintCallable)
void OnTick(float deltaTime);
```

**Target:** a live `UMIAGA_Player_Sleep` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onplaymontagefailed"></a>
### OnPlayMontageFailed


<!-- auto-summary:methods:OnPlayMontageFailed -->

> **Summary.** Failure fires once per ability.

```cpp
UFUNCTION(BlueprintCallable)
void OnPlayMontageFailed();
```

**Target:** a live `UMIAGA_Player_Sleep` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onplaymontagecompleted"></a>
### OnPlayMontageCompleted


<!-- auto-summary:methods:OnPlayMontageCompleted -->

> **Summary.** SleepHours supplies the native duration.

```cpp
UFUNCTION(BlueprintCallable)
void OnPlayMontageCompleted();
```

**Target:** a live `UMIAGA_Player_Sleep` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onexpiredresetweatherwait"></a>
### OnExpiredResetWeatherWait


<!-- auto-summary:methods:OnExpiredResetWeatherWait -->

> **Summary.** Requests a weather reset on the player game instance.

```cpp
UFUNCTION(BlueprintCallable)
void OnExpiredResetWeatherWait();
```

**Target:** a live `UMIAGA_Player_Sleep` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onexpiredfadeoutwait"></a>
### OnExpiredFadeOutWait


<!-- auto-summary:methods:OnExpiredFadeOutWait -->

> **Summary.** Finishes the sleep timer.

```cpp
UFUNCTION(BlueprintCallable)
void OnExpiredFadeOutWait();
```

**Target:** a live `UMIAGA_Player_Sleep` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_sleepingui_animout"></a>
### BP_SleepingUI_AnimOut


<!-- auto-summary:methods:BP_SleepingUI_AnimOut -->

> **Summary.** Performs Blueprint sleeping user interface anim out using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_SleepingUI_AnimOut();
```

**Target:** a live `UMIAGA_Player_Sleep` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_sleepingui_animin"></a>
### BP_SleepingUI_AnimIn


<!-- auto-summary:methods:BP_SleepingUI_AnimIn -->

> **Summary.** Performs Blueprint sleeping user interface anim in using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_SleepingUI_AnimIn();
```

**Target:** a live `UMIAGA_Player_Sleep` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### NormalMontages


<!-- auto-summary:fields:NormalMontages -->

> **Summary.** Stored normal montages value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAGA_Player_SleepMontageInfo NormalMontages;
```

Connected types: [FMIAGA_Player_SleepMontageInfo](MIAGA_Player_SleepMontageInfo.md).

### RiskOfAttackScale


<!-- auto-summary:fields:RiskOfAttackScale -->

> **Summary.** Rate or multiplier for risk of attack scale.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RiskOfAttackScale;
```

### SleepingWaitTimeBase


<!-- auto-summary:fields:SleepingWaitTimeBase -->

> **Summary.** Numeric value for sleeping wait time base.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SleepingWaitTimeBase;
```

### SleepingWaitTimePerHour


<!-- auto-summary:fields:SleepingWaitTimePerHour -->

> **Summary.** Numeric value for sleeping wait time per hour.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SleepingWaitTimePerHour;
```

### PlayingMontage


<!-- auto-summary:fields:PlayingMontage -->

> **Summary.** Reference to the playing montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* PlayingMontage;
```

### PlayMontageQueue


<!-- auto-summary:fields:PlayMontageQueue -->

> **Summary.** Collection of play montage queue values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<UAnimMontage*> PlayMontageQueue;
```

### CurrentTask


<!-- auto-summary:fields:CurrentTask -->

> **Summary.** Reference to the current task object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UGameplayTask* CurrentTask;
```
