# UMIAPadInterface

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Interface · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines pad interface gameplay or editor data and behavior; extends interface.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAPadInterface">Open this type in the interactive class reference</a>

```cpp
class UMIAPadInterface : public UInterface
class IMIAPadInterface : public IInterface
```

## Inheritance and interfaces

- `UInterface` (engine/external)
- `IInterface` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnReleasedRU](#fn-onreleasedru) | overridable native event; callable |
| [OnReleasedRR](#fn-onreleasedrr) | overridable native event; callable |
| [OnReleasedRL](#fn-onreleasedrl) | overridable native event; callable |
| [OnReleasedRD](#fn-onreleasedrd) | overridable native event; callable |
| [OnReleasedR3](#fn-onreleasedr3) | overridable native event; callable |
| [OnReleasedR2](#fn-onreleasedr2) | overridable native event; callable |
| [OnReleasedR1](#fn-onreleasedr1) | overridable native event; callable |
| [OnReleasedOK](#fn-onreleasedok) | overridable native event; callable |
| [OnReleasedLU_DigitalOnly](#fn-onreleasedlu_digitalonly) | overridable native event; callable |
| [OnReleasedLU](#fn-onreleasedlu) | overridable native event; callable |
| [OnReleasedLR_DigitalOnly](#fn-onreleasedlr_digitalonly) | overridable native event; callable |
| [OnReleasedLR](#fn-onreleasedlr) | overridable native event; callable |
| [OnReleasedLL_DigitalOnly](#fn-onreleasedll_digitalonly) | overridable native event; callable |
| [OnReleasedLL](#fn-onreleasedll) | overridable native event; callable |
| [OnReleasedLD_DigitalOnly](#fn-onreleasedld_digitalonly) | overridable native event; callable |
| [OnReleasedLD](#fn-onreleasedld) | overridable native event; callable |
| [OnReleasedL3](#fn-onreleasedl3) | overridable native event; callable |
| [OnReleasedL2](#fn-onreleasedl2) | overridable native event; callable |
| [OnReleasedL1](#fn-onreleasedl1) | overridable native event; callable |
| [OnReleasedCancel](#fn-onreleasedcancel) | overridable native event; callable |
| [OnPressedRU](#fn-onpressedru) | overridable native event; callable |
| [OnPressedRR](#fn-onpressedrr) | overridable native event; callable |
| [OnPressedRL](#fn-onpressedrl) | overridable native event; callable |
| [OnPressedRD](#fn-onpressedrd) | overridable native event; callable |
| [OnPressedR3](#fn-onpressedr3) | overridable native event; callable |
| [OnPressedR2](#fn-onpressedr2) | overridable native event; callable |
| [OnPressedR1](#fn-onpressedr1) | overridable native event; callable |
| [OnPressedOK](#fn-onpressedok) | overridable native event; callable |
| [OnPressedLU_DigitalOnly](#fn-onpressedlu_digitalonly) | overridable native event; callable |
| [OnPressedLU](#fn-onpressedlu) | overridable native event; callable |
| [OnPressedLR_DigitalOnly](#fn-onpressedlr_digitalonly) | overridable native event; callable |
| [OnPressedLR](#fn-onpressedlr) | overridable native event; callable |
| [OnPressedLL_DigitalOnly](#fn-onpressedll_digitalonly) | overridable native event; callable |
| [OnPressedLL](#fn-onpressedll) | overridable native event; callable |
| [OnPressedLD_DigitalOnly](#fn-onpressedld_digitalonly) | overridable native event; callable |
| [OnPressedLD](#fn-onpressedld) | overridable native event; callable |
| [OnPressedL3](#fn-onpressedl3) | overridable native event; callable |
| [OnPressedL2](#fn-onpressedl2) | overridable native event; callable |
| [OnPressedL1](#fn-onpressedl1) | overridable native event; callable |
| [OnPressedCancel](#fn-onpressedcancel) | overridable native event; callable |
| [OnInputRightLeverUD](#fn-oninputrightleverud) | overridable native event; callable |
| [OnInputRightLeverLR](#fn-oninputrightleverlr) | overridable native event; callable |
| [OnInputMouseUD](#fn-oninputmouseud) | overridable native event; callable |
| [OnInputMouseLR](#fn-oninputmouselr) | overridable native event; callable |
| [OnInputLeftLeverUD](#fn-oninputleftleverud) | overridable native event; callable |
| [OnInputLeftLeverLR](#fn-oninputleftleverlr) | overridable native event; callable |

<a id="fn-onreleasedru"></a>
### OnReleasedRU


<!-- auto-summary:methods:OnReleasedRU -->

> **Summary.** Handles the released ru event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnReleasedRU();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onreleasedrr"></a>
### OnReleasedRR


<!-- auto-summary:methods:OnReleasedRR -->

> **Summary.** Handles the released rr event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnReleasedRR();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onreleasedrl"></a>
### OnReleasedRL


<!-- auto-summary:methods:OnReleasedRL -->

> **Summary.** Handles the released rl event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnReleasedRL();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onreleasedrd"></a>
### OnReleasedRD


<!-- auto-summary:methods:OnReleasedRD -->

> **Summary.** Handles the released rd event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnReleasedRD();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onreleasedr3"></a>
### OnReleasedR3


<!-- auto-summary:methods:OnReleasedR3 -->

> **Summary.** Handles the released r3 event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnReleasedR3();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onreleasedr2"></a>
### OnReleasedR2


<!-- auto-summary:methods:OnReleasedR2 -->

> **Summary.** Handles the released r2 event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnReleasedR2();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onreleasedr1"></a>
### OnReleasedR1


<!-- auto-summary:methods:OnReleasedR1 -->

> **Summary.** Handles the released r1 event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnReleasedR1();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onreleasedok"></a>
### OnReleasedOK


<!-- auto-summary:methods:OnReleasedOK -->

> **Summary.** Handles the released ok event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnReleasedOK();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onreleasedlu_digitalonly"></a>
### OnReleasedLU_DigitalOnly


<!-- auto-summary:methods:OnReleasedLU_DigitalOnly -->

> **Summary.** Handles the released lu digital only event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnReleasedLU_DigitalOnly();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onreleasedlu"></a>
### OnReleasedLU


<!-- auto-summary:methods:OnReleasedLU -->

> **Summary.** Handles the released lu event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnReleasedLU();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onreleasedlr_digitalonly"></a>
### OnReleasedLR_DigitalOnly


<!-- auto-summary:methods:OnReleasedLR_DigitalOnly -->

> **Summary.** Handles the released lr digital only event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnReleasedLR_DigitalOnly();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onreleasedlr"></a>
### OnReleasedLR


<!-- auto-summary:methods:OnReleasedLR -->

> **Summary.** Handles the released lr event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnReleasedLR();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onreleasedll_digitalonly"></a>
### OnReleasedLL_DigitalOnly


<!-- auto-summary:methods:OnReleasedLL_DigitalOnly -->

> **Summary.** Handles the released ll digital only event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnReleasedLL_DigitalOnly();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onreleasedll"></a>
### OnReleasedLL


<!-- auto-summary:methods:OnReleasedLL -->

> **Summary.** Handles the released ll event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnReleasedLL();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onreleasedld_digitalonly"></a>
### OnReleasedLD_DigitalOnly


<!-- auto-summary:methods:OnReleasedLD_DigitalOnly -->

> **Summary.** Handles the released ld digital only event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnReleasedLD_DigitalOnly();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onreleasedld"></a>
### OnReleasedLD


<!-- auto-summary:methods:OnReleasedLD -->

> **Summary.** Handles the released ld event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnReleasedLD();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onreleasedl3"></a>
### OnReleasedL3


<!-- auto-summary:methods:OnReleasedL3 -->

> **Summary.** Handles the released l3 event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnReleasedL3();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onreleasedl2"></a>
### OnReleasedL2


<!-- auto-summary:methods:OnReleasedL2 -->

> **Summary.** Handles the released l2 event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnReleasedL2();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onreleasedl1"></a>
### OnReleasedL1


<!-- auto-summary:methods:OnReleasedL1 -->

> **Summary.** Handles the released l1 event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnReleasedL1();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onreleasedcancel"></a>
### OnReleasedCancel


<!-- auto-summary:methods:OnReleasedCancel -->

> **Summary.** Handles the released cancel event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnReleasedCancel();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onpressedru"></a>
### OnPressedRU


<!-- auto-summary:methods:OnPressedRU -->

> **Summary.** Handles the pressed ru event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnPressedRU();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onpressedrr"></a>
### OnPressedRR


<!-- auto-summary:methods:OnPressedRR -->

> **Summary.** Handles the pressed rr event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnPressedRR();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onpressedrl"></a>
### OnPressedRL


<!-- auto-summary:methods:OnPressedRL -->

> **Summary.** Handles the pressed rl event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnPressedRL();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onpressedrd"></a>
### OnPressedRD


<!-- auto-summary:methods:OnPressedRD -->

> **Summary.** Handles the pressed rd event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnPressedRD();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onpressedr3"></a>
### OnPressedR3


<!-- auto-summary:methods:OnPressedR3 -->

> **Summary.** Handles the pressed r3 event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnPressedR3();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onpressedr2"></a>
### OnPressedR2


<!-- auto-summary:methods:OnPressedR2 -->

> **Summary.** Handles the pressed r2 event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnPressedR2();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onpressedr1"></a>
### OnPressedR1


<!-- auto-summary:methods:OnPressedR1 -->

> **Summary.** Handles the pressed r1 event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnPressedR1();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onpressedok"></a>
### OnPressedOK


<!-- auto-summary:methods:OnPressedOK -->

> **Summary.** Handles the pressed ok event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnPressedOK();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onpressedlu_digitalonly"></a>
### OnPressedLU_DigitalOnly


<!-- auto-summary:methods:OnPressedLU_DigitalOnly -->

> **Summary.** Handles the pressed lu digital only event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnPressedLU_DigitalOnly();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onpressedlu"></a>
### OnPressedLU


<!-- auto-summary:methods:OnPressedLU -->

> **Summary.** Handles the pressed lu event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnPressedLU();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onpressedlr_digitalonly"></a>
### OnPressedLR_DigitalOnly


<!-- auto-summary:methods:OnPressedLR_DigitalOnly -->

> **Summary.** Handles the pressed lr digital only event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnPressedLR_DigitalOnly();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onpressedlr"></a>
### OnPressedLR


<!-- auto-summary:methods:OnPressedLR -->

> **Summary.** Handles the pressed lr event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnPressedLR();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onpressedll_digitalonly"></a>
### OnPressedLL_DigitalOnly


<!-- auto-summary:methods:OnPressedLL_DigitalOnly -->

> **Summary.** Handles the pressed ll digital only event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnPressedLL_DigitalOnly();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onpressedll"></a>
### OnPressedLL


<!-- auto-summary:methods:OnPressedLL -->

> **Summary.** Handles the pressed ll event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnPressedLL();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onpressedld_digitalonly"></a>
### OnPressedLD_DigitalOnly


<!-- auto-summary:methods:OnPressedLD_DigitalOnly -->

> **Summary.** Handles the pressed ld digital only event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnPressedLD_DigitalOnly();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onpressedld"></a>
### OnPressedLD


<!-- auto-summary:methods:OnPressedLD -->

> **Summary.** Handles the pressed ld event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnPressedLD();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onpressedl3"></a>
### OnPressedL3


<!-- auto-summary:methods:OnPressedL3 -->

> **Summary.** Handles the pressed l3 event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnPressedL3();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onpressedl2"></a>
### OnPressedL2


<!-- auto-summary:methods:OnPressedL2 -->

> **Summary.** Handles the pressed l2 event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnPressedL2();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onpressedl1"></a>
### OnPressedL1


<!-- auto-summary:methods:OnPressedL1 -->

> **Summary.** Handles the pressed l1 event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnPressedL1();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onpressedcancel"></a>
### OnPressedCancel


<!-- auto-summary:methods:OnPressedCancel -->

> **Summary.** Handles the pressed cancel event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnPressedCancel();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-oninputrightleverud"></a>
### OnInputRightLeverUD


<!-- auto-summary:methods:OnInputRightLeverUD -->

> **Summary.** Handles the input right lever ud event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnInputRightLeverUD(float AxisValue);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `AxisValue` | Input | `float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-oninputrightleverlr"></a>
### OnInputRightLeverLR


<!-- auto-summary:methods:OnInputRightLeverLR -->

> **Summary.** Handles the input right lever lr event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnInputRightLeverLR(float AxisValue);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `AxisValue` | Input | `float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-oninputmouseud"></a>
### OnInputMouseUD


<!-- auto-summary:methods:OnInputMouseUD -->

> **Summary.** Handles the input mouse ud event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnInputMouseUD(float AxisValue);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `AxisValue` | Input | `float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-oninputmouselr"></a>
### OnInputMouseLR


<!-- auto-summary:methods:OnInputMouseLR -->

> **Summary.** Handles the input mouse lr event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnInputMouseLR(float AxisValue);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `AxisValue` | Input | `float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-oninputleftleverud"></a>
### OnInputLeftLeverUD


<!-- auto-summary:methods:OnInputLeftLeverUD -->

> **Summary.** Handles the input left lever ud event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnInputLeftLeverUD(float AxisValue);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `AxisValue` | Input | `float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-oninputleftleverlr"></a>
### OnInputLeftLeverLR


<!-- auto-summary:methods:OnInputLeftLeverLR -->

> **Summary.** Handles the input left lever lr event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnInputLeftLeverLR(float AxisValue);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `AxisValue` | Input | `float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerBase](MIAPlayerBase.md) | inherits | parent / interface |
| [AMIAPlayerController](MIAPlayerController.md) | inherits | parent / interface |
| [UMIAAssistListWidget](MIAAssistListWidget.md) | inherits | parent / interface |
| [UMIAGA_CharacterBase](MIAGA_CharacterBase.md) | inherits | parent / interface |
