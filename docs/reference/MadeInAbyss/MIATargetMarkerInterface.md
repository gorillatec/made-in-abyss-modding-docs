# UMIATargetMarkerInterface

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Interface · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines target marker interface gameplay or editor data and behavior; extends interface.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIATargetMarkerInterface">Open this type in the interactive class reference</a>

```cpp
class UMIATargetMarkerInterface : public UInterface
class IMIATargetMarkerInterface : public IInterface
```

## Inheritance and interfaces

- `UInterface` (engine/external)
- `IInterface` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetScale](#fn-setscale) | overridable native event; callable |
| [SetOutRangeMarkerAlpha](#fn-setoutrangemarkeralpha) | overridable native event; callable |
| [SetLocation3D](#fn-setlocation3d) | overridable native event; callable |
| [SetInRangeMarkerAlpha](#fn-setinrangemarkeralpha) | overridable native event; callable |
| [OutRangeMarkerOut](#fn-outrangemarkerout) | overridable native event; callable |
| [OutRangeMarkerIn](#fn-outrangemarkerin) | overridable native event; callable |
| [InRangeMarkerOut](#fn-inrangemarkerout) | overridable native event; callable |
| [InRangeMarkerIn](#fn-inrangemarkerin) | overridable native event; callable |
| [EndProcess](#fn-endprocess) | overridable native event; callable |

<a id="fn-setscale"></a>
### SetScale


<!-- auto-summary:methods:SetScale -->

> **Summary.** Sets or updates scale.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void SetScale(float Scale);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Scale` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setoutrangemarkeralpha"></a>
### SetOutRangeMarkerAlpha


<!-- auto-summary:methods:SetOutRangeMarkerAlpha -->

> **Summary.** Sets or updates out range marker alpha.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void SetOutRangeMarkerAlpha(float Alpha);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Alpha` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setlocation3d"></a>
### SetLocation3D


<!-- auto-summary:methods:SetLocation3D -->

> **Summary.** Sets or updates location3 d.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void SetLocation3D(FVector Loc);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Loc` | Input | `FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setinrangemarkeralpha"></a>
### SetInRangeMarkerAlpha


<!-- auto-summary:methods:SetInRangeMarkerAlpha -->

> **Summary.** Sets or updates in range marker alpha.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void SetInRangeMarkerAlpha(float Alpha);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Alpha` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-outrangemarkerout"></a>
### OutRangeMarkerOut


<!-- auto-summary:methods:OutRangeMarkerOut -->

> **Summary.** Performs out range marker out using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OutRangeMarkerOut();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-outrangemarkerin"></a>
### OutRangeMarkerIn


<!-- auto-summary:methods:OutRangeMarkerIn -->

> **Summary.** Performs out range marker in using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OutRangeMarkerIn();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-inrangemarkerout"></a>
### InRangeMarkerOut


<!-- auto-summary:methods:InRangeMarkerOut -->

> **Summary.** Performs in range marker out using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void InRangeMarkerOut();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-inrangemarkerin"></a>
### InRangeMarkerIn


<!-- auto-summary:methods:InRangeMarkerIn -->

> **Summary.** Performs in range marker in using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void InRangeMarkerIn();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-endprocess"></a>
### EndProcess


<!-- auto-summary:methods:EndProcess -->

> **Summary.** Performs end process using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void EndProcess();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
