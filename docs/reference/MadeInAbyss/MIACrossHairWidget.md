# UMIACrossHairWidget

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Displays or manages cross hair interface elements; extends pause user widget.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIACrossHairWidget">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIACrossHairWidget : public UPauseUserWidget
```

## Inheritance and interfaces

- [UPauseUserWidget](PauseUserWidget.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetSpreadDecreaseSpeed](#fn-setspreaddecreasespeed) | callable |
| [SetPredictHitFlag](#fn-setpredicthitflag) | callable |
| [PauseDecreaseSpread](#fn-pausedecreasespread) | callable |
| [OnTick](#fn-ontick) | callable |
| [InitParam](#fn-initparam) | callable |
| [Init](#fn-init) | callable |
| [IncreaseSpread](#fn-increasespread) | callable |
| [GetSpreadRate](#fn-getspreadrate) | pure |

<a id="fn-setspreaddecreasespeed"></a>
### SetSpreadDecreaseSpeed


<!-- auto-summary:methods:SetSpreadDecreaseSpeed -->

> **Summary.** Sets crosshair spread recovery speed and refreshes spread state using the native unit scale.

```cpp
UFUNCTION(BlueprintCallable)
void SetSpreadDecreaseSpeed(float Speed);
```

**Target:** a live `UMIACrossHairWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Speed` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setpredicthitflag"></a>
### SetPredictHitFlag


<!-- auto-summary:methods:SetPredictHitFlag -->

> **Summary.** Sets predict hit flag.

```cpp
UFUNCTION(BlueprintCallable)
void SetPredictHitFlag(bool bHit);
```

**Target:** a live `UMIACrossHairWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bHit` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-pausedecreasespread"></a>
### PauseDecreaseSpread


<!-- auto-summary:methods:PauseDecreaseSpread -->

> **Summary.** Handles pause decrease spread.

```cpp
UFUNCTION(BlueprintCallable)
void PauseDecreaseSpread(bool bPause);
```

**Target:** a live `UMIACrossHairWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bPause` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ontick"></a>
### OnTick


<!-- auto-summary:methods:OnTick -->

> **Summary.** Applies observed four-direction translation and color.

```cpp
UFUNCTION(BlueprintCallable)
void OnTick(float deltaTime);
```

**Target:** a live `UMIACrossHairWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initparam"></a>
### InitParam


<!-- auto-summary:methods:InitParam -->

> **Summary.** Initializes param.

```cpp
UFUNCTION(BlueprintCallable)
void InitParam(float maxSpreadUnit, float decSpreadTime, float decSpreadSpeed);
```

**Target:** a live `UMIACrossHairWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `maxSpreadUnit` | Input | `float` | — |
| `decSpreadTime` | Input | `float` | — |
| `decSpreadSpeed` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-init"></a>
### Init


<!-- auto-summary:methods:Init -->

> **Summary.** Initializes the crosshair widget and its target display.

```cpp
UFUNCTION(BlueprintCallable)
void Init(UImage* arrowTop, UImage* arrowBottom, UImage* arrowLeft, UImage* arrowRight, TArray<UImage*> miscParts);
```

**Target:** a live `UMIACrossHairWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `arrowTop` | Input | `UImage*` | — |
| `arrowBottom` | Input | `UImage*` | — |
| `arrowLeft` | Input | `UImage*` | — |
| `arrowRight` | Input | `UImage*` | — |
| `miscParts` | Input | `TArray<UImage*>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-increasespread"></a>
### IncreaseSpread


<!-- auto-summary:methods:IncreaseSpread -->

> **Summary.** Handles increase spread.

```cpp
UFUNCTION(BlueprintCallable)
void IncreaseSpread(float Amount);
```

**Target:** a live `UMIACrossHairWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Amount` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getspreadrate"></a>
### GetSpreadRate


<!-- auto-summary:methods:GetSpreadRate -->

> **Summary.** Returns spread.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetSpreadRate() const;
```

**Target:** a live `UMIACrossHairWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### PredictHitColor


<!-- auto-summary:fields:PredictHitColor -->

> **Summary.** Stored predict hit color value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FLinearColor PredictHitColor;
```

### NormalColor


<!-- auto-summary:fields:NormalColor -->

> **Summary.** Stored normal color value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FLinearColor NormalColor;
```

### RefArrowTop


<!-- auto-summary:fields:RefArrowTop -->

> **Summary.** Reference to the ref arrow top object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
UImage* RefArrowTop;
```

### RefArrowBottom


<!-- auto-summary:fields:RefArrowBottom -->

> **Summary.** Reference to the ref arrow bottom object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
UImage* RefArrowBottom;
```

### RefArrowLeft


<!-- auto-summary:fields:RefArrowLeft -->

> **Summary.** Reference to the ref arrow left object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
UImage* RefArrowLeft;
```

### RefArrowRight


<!-- auto-summary:fields:RefArrowRight -->

> **Summary.** Reference to the ref arrow right object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
UImage* RefArrowRight;
```

### RefMiscParts


<!-- auto-summary:fields:RefMiscParts -->

> **Summary.** Collection of ref misc parts values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
TArray<UImage*> RefMiscParts;
```
