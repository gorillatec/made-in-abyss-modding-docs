# UMIAFishingPointInterface

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Interface · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines fishing point interface gameplay or editor data and behavior; extends interface.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAFishingPointInterface">Open this type in the interactive class reference</a>

```cpp
class UMIAFishingPointInterface : public UInterface
class IMIAFishingPointInterface : public IInterface
```

## Inheritance and interfaces

- `UInterface` (engine/external)
- `IInterface` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [StartFishOnGround](#fn-startfishonground) | overridable native event; callable |
| [ShowFishingHelp](#fn-showfishinghelp) | overridable native event; callable |
| [OnStateStart](#fn-onstatestart) | overridable native event; callable |
| [OnStateEnd](#fn-onstateend) | overridable native event; callable |
| [InitFishOnGround](#fn-initfishonground) | overridable native event; callable |
| [GetFishSpawner](#fn-getfishspawner) | overridable native event; pure (UE4 const/output rule) |
| [GetFishingPointHelperComponent](#fn-getfishingpointhelpercomponent) | overridable native event; pure (UE4 const/output rule) |
| [GetFishingHelpOK](#fn-getfishinghelpok) | overridable native event; pure (UE4 const/output rule) |
| [GetFilletPointLocation](#fn-getfilletpointlocation) | overridable native event; pure (UE4 const/output rule) |
| [GetDodgeDirection](#fn-getdodgedirection) | overridable native event; pure (UE4 const/output rule) |
| [GetCastLocation](#fn-getcastlocation) | overridable native event; pure (UE4 const/output rule) |

<a id="fn-startfishonground"></a>
### StartFishOnGround


<!-- auto-summary:methods:StartFishOnGround -->

> **Summary.** Starts fish on ground behavior.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void StartFishOnGround();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-showfishinghelp"></a>
### ShowFishingHelp


<!-- auto-summary:methods:ShowFishingHelp -->

> **Summary.** Shows fishing help in the current view.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void ShowFishingHelp(bool bShow);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bShow` | Input | `bool` | — |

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

<a id="fn-initfishonground"></a>
### InitFishOnGround


<!-- auto-summary:methods:InitFishOnGround -->

> **Summary.** Initializes fish on ground data.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void InitFishOnGround(UAnimSequence* anim, int32 FishID);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `anim` | Input | `UAnimSequence*` | — |
| `FishID` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getfishspawner"></a>
### GetFishSpawner


<!-- auto-summary:methods:GetFishSpawner -->

> **Summary.** Returns fish spawner data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
AMIAFishSpawn* GetFishSpawner() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `AMIAFishSpawn*` | [AMIAFishSpawn](MIAFishSpawn.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getfishingpointhelpercomponent"></a>
### GetFishingPointHelperComponent


<!-- auto-summary:methods:GetFishingPointHelperComponent -->

> **Summary.** Returns fishing point helper component data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
UMIAFishingPointHelperComponent* GetFishingPointHelperComponent() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `UMIAFishingPointHelperComponent*` | [UMIAFishingPointHelperComponent](MIAFishingPointHelperComponent.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getfishinghelpok"></a>
### GetFishingHelpOK


<!-- auto-summary:methods:GetFishingHelpOK -->

> **Summary.** Returns fishing help ok data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
UMIAWidgetComponent* GetFishingHelpOK() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `UMIAWidgetComponent*` | [UMIAWidgetComponent](MIAWidgetComponent.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getfilletpointlocation"></a>
### GetFilletPointLocation


<!-- auto-summary:methods:GetFilletPointLocation -->

> **Summary.** Returns fillet point location data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
FVector GetFilletPointLocation() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getdodgedirection"></a>
### GetDodgeDirection


<!-- auto-summary:methods:GetDodgeDirection -->

> **Summary.** Returns dodge direction data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
FVector GetDodgeDirection() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcastlocation"></a>
### GetCastLocation


<!-- auto-summary:methods:GetCastLocation -->

> **Summary.** Returns cast location data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
FVector GetCastLocation() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
