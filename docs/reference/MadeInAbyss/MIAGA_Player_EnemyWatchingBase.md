# UMIAGA_Player_EnemyWatchingBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared ga player enemy watching behavior and data; extends ga player base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_EnemyWatchingBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_EnemyWatchingBase : public UMIAGA_PlayerBase
```

## Inheritance and interfaces

- [UMIAGA_PlayerBase](MIAGA_PlayerBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnTick](#fn-ontick) | callable |
| [OnExpiredDelayTime](#fn-onexpireddelaytime) | callable |
| [BP_OnUpdatedViewScale](#fn-bp_onupdatedviewscale) | Blueprint implementation event; callable |

<a id="fn-ontick"></a>
### OnTick


<!-- auto-summary:methods:OnTick -->

> **Summary.** Handles the tick event.

```cpp
UFUNCTION(BlueprintCallable)
void OnTick(float deltaTime);
```

**Target:** a live `UMIAGA_Player_EnemyWatchingBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onexpireddelaytime"></a>
### OnExpiredDelayTime


<!-- auto-summary:methods:OnExpiredDelayTime -->

> **Summary.** Handles the expired delay time event.

```cpp
UFUNCTION(BlueprintCallable)
void OnExpiredDelayTime();
```

**Target:** a live `UMIAGA_Player_EnemyWatchingBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onupdatedviewscale"></a>
### BP_OnUpdatedViewScale


<!-- auto-summary:methods:BP_OnUpdatedViewScale -->

> **Summary.** Performs Blueprint on updated view scale using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnUpdatedViewScale();
```

**Target:** a live `UMIAGA_Player_EnemyWatchingBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### RefFieldScope


<!-- auto-summary:fields:RefFieldScope -->

> **Summary.** Reference to the ref field scope object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAHoldingItem_FieldScopeBase* RefFieldScope;
```

Connected types: [AMIAHoldingItem_FieldScopeBase](MIAHoldingItem_FieldScopeBase.md).

### RefCamera


<!-- auto-summary:fields:RefCamera -->

> **Summary.** Reference to the ref camera object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIATPSCameraBase* RefCamera;
```

Connected types: [AMIATPSCameraBase](MIATPSCameraBase.md).

### KeyRepeatWaitFirst


<!-- auto-summary:fields:KeyRepeatWaitFirst -->

> **Summary.** Numeric value for key repeat wait first.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float KeyRepeatWaitFirst;
```

### KeyRepeatWaitSecond


<!-- auto-summary:fields:KeyRepeatWaitSecond -->

> **Summary.** Numeric value for key repeat wait second.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float KeyRepeatWaitSecond;
```

### ZoomStep


<!-- auto-summary:fields:ZoomStep -->

> **Summary.** Numeric value for zoom step.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ZoomStep;
```

### ZoomInterpSpeed


<!-- auto-summary:fields:ZoomInterpSpeed -->

> **Summary.** Rate or multiplier for zoom interp speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ZoomInterpSpeed;
```

### RecognitionDistStep


<!-- auto-summary:fields:RecognitionDistStep -->

> **Summary.** Numeric value for recognition dist step.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RecognitionDistStep;
```

### AnalysisDurationTime


<!-- auto-summary:fields:AnalysisDurationTime -->

> **Summary.** Timing value for analysis duration time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AnalysisDurationTime;
```

### RegressRate


<!-- auto-summary:fields:RegressRate -->

> **Summary.** Rate or multiplier for regress rate.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RegressRate;
```

### OutsideCameraThreshold


<!-- auto-summary:fields:OutsideCameraThreshold -->

> **Summary.** Numeric value for outside camera threshold.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float OutsideCameraThreshold;
```

### RStickCorrectScale


<!-- auto-summary:fields:RStickCorrectScale -->

> **Summary.** Rate or multiplier for r stick correct scale.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RStickCorrectScale;
```

### ViewScale


<!-- auto-summary:fields:ViewScale -->

> **Summary.** Rate or multiplier for view scale.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ViewScale;
```

### IntViewScale


<!-- auto-summary:fields:IntViewScale -->

> **Summary.** Rate or multiplier for int view scale.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 IntViewScale;
```

### LastTraceHitChara


<!-- auto-summary:fields:LastTraceHitChara -->

> **Summary.** Reference to the last trace hit chara object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
TWeakObjectPtr<ACharacter> LastTraceHitChara;
```

### ActiveChara


<!-- auto-summary:fields:ActiveChara -->

> **Summary.** Reference to the active chara object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
TWeakObjectPtr<ACharacter> ActiveChara;
```

### ZoomSE


<!-- auto-summary:fields:ZoomSE -->

> **Summary.** Reference to the zoom se object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
UAudioComponent* ZoomSE;
```

### AnalyzingSE


<!-- auto-summary:fields:AnalyzingSE -->

> **Summary.** Reference to the analyzing se object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
UAudioComponent* AnalyzingSE;
```
