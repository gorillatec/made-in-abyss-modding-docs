# UMIAGA_Player_Sleep

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 40 · C++ access: `public` · callable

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

Header line 44 · C++ access: `private` · callable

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

Header line 47 · C++ access: `private` · callable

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

Header line 50 · C++ access: `private` · callable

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

Header line 53 · C++ access: `private` · callable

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

Header line 56 · C++ access: `private` · callable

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

Header line 60 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 63 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 15 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAGA_Player_SleepMontageInfo NormalMontages;
```

Connected types: [FMIAGA_Player_SleepMontageInfo](MIAGA_Player_SleepMontageInfo.md).

### RiskOfAttackScale

Header line 18 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RiskOfAttackScale;
```

### SleepingWaitTimeBase

Header line 21 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SleepingWaitTimeBase;
```

### SleepingWaitTimePerHour

Header line 24 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SleepingWaitTimePerHour;
```

### PlayingMontage

Header line 28 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* PlayingMontage;
```

### PlayMontageQueue

Header line 31 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<UAnimMontage*> PlayMontageQueue;
```

### CurrentTask

Header line 34 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UGameplayTask* CurrentTask;
```
