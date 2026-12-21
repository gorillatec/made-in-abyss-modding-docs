# UMIAKaginematsuInterface

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Interface · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines kaginematsu interface gameplay or editor data and behavior; extends interface.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAKaginematsuInterface">Open this type in the interactive class reference</a>

```cpp
class UMIAKaginematsuInterface : public UInterface
class IMIAKaginematsuInterface : public IInterface
```

## Inheritance and interfaces

- `UInterface` (engine/external)
- `IInterface` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [ShowDummyRope](#fn-showdummyrope) | overridable native event; callable |
| [OnStateStart](#fn-onstatestart) | overridable native event; callable |
| [OnStateEnd](#fn-onstateend) | overridable native event; callable |
| [OnHakenSet](#fn-onhakenset) | overridable native event; callable |
| [IsHakenSet](#fn-ishakenset) | overridable native event; pure (UE4 const/output rule) |
| [HideDummyRope](#fn-hidedummyrope) | overridable native event; callable |
| [GetRopeLength](#fn-getropelength) | overridable native event; callable |
| [GetRope](#fn-getrope) | overridable native event; callable |
| [GetArrow](#fn-getarrow) | overridable native event; callable |
| [Cleanup](#fn-cleanup) | overridable native event; callable |
| [CanBottomApproach](#fn-canbottomapproach) | overridable native event; pure (UE4 const/output rule) |

<a id="fn-showdummyrope"></a>
### ShowDummyRope


<!-- auto-summary:methods:ShowDummyRope -->

> **Summary.** Shows dummy rope in the current view.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void ShowDummyRope(bool bNewSetup);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bNewSetup` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onstatestart"></a>
### OnStateStart


<!-- auto-summary:methods:OnStateStart -->

> **Summary.** Handles the state start event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnStateStart(const FGameplayTag& Tag);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tag` | Input | `const FGameplayTag&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onstateend"></a>
### OnStateEnd


<!-- auto-summary:methods:OnStateEnd -->

> **Summary.** Handles the state end event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnStateEnd(const FGameplayTag& Tag, bool bInterrupted);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tag` | Input | `const FGameplayTag&` | — |
| `bInterrupted` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onhakenset"></a>
### OnHakenSet


<!-- auto-summary:methods:OnHakenSet -->

> **Summary.** Handles the haken set event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnHakenSet(UStaticMesh* Mesh);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Mesh` | Input | `UStaticMesh*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ishakenset"></a>
### IsHakenSet


<!-- auto-summary:methods:IsHakenSet -->

> **Summary.** Reports whether haken set is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool IsHakenSet() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-hidedummyrope"></a>
### HideDummyRope


<!-- auto-summary:methods:HideDummyRope -->

> **Summary.** Hides dummy rope from view.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void HideDummyRope(bool bHookRope);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bHookRope` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getropelength"></a>
### GetRopeLength


<!-- auto-summary:methods:GetRopeLength -->

> **Summary.** Returns rope length data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
float GetRopeLength();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getrope"></a>
### GetRope


<!-- auto-summary:methods:GetRope -->

> **Summary.** Returns rope data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
UMIACableComponent* GetRope();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `UMIACableComponent*` | [UMIACableComponent](MIACableComponent.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getarrow"></a>
### GetArrow


<!-- auto-summary:methods:GetArrow -->

> **Summary.** Returns arrow data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
UArrowComponent* GetArrow(EMIAKaginematsuArrowType Type);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Type` | Input | `EMIAKaginematsuArrowType` | [EMIAKaginematsuArrowType](EMIAKaginematsuArrowType.md) |
| Return value | Output | `UArrowComponent*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-cleanup"></a>
### Cleanup


<!-- auto-summary:methods:Cleanup -->

> **Summary.** Performs cleanup using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void Cleanup();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canbottomapproach"></a>
### CanBottomApproach


<!-- auto-summary:methods:CanBottomApproach -->

> **Summary.** Checks whether bottom approach is allowed.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool CanBottomApproach() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
