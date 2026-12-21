# AMIARopeBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared rope behavior and data; extends actor.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIARopeBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIARopeBase : public AActor
```

## Inheritance and interfaces

- `AActor` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [UpdateTileMaterial](#fn-updatetilematerial) | callable |
| [UpdateCableLocationAndLength](#fn-updatecablelocationandlength) | callable |
| [Setup](#fn-setup) | callable |
| [SetUnusedRope](#fn-setunusedrope) | callable |
| [SetProperLength](#fn-setproperlength) | callable |
| [Remove](#fn-remove) | callable |
| [OnReleaseRope](#fn-onreleaserope) | callable |
| [OnCatchRope](#fn-oncatchrope) | callable |
| [GetStartEndLocation](#fn-getstartendlocation) | pure |
| [GetFirstRopeLength](#fn-getfirstropelength) | pure |
| [Enabled](#fn-enabled) | callable |
| [Disabled](#fn-disabled) | callable |
| [DetachFrom](#fn-detachfrom) | callable |
| [AttachTo](#fn-attachto) | callable |

<a id="fn-updatetilematerial"></a>
### UpdateTileMaterial


<!-- auto-summary:methods:UpdateTileMaterial -->

> **Summary.** Updates tile material from current game state.

```cpp
UFUNCTION(BlueprintCallable)
void UpdateTileMaterial();
```

**Target:** a live `AMIARopeBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-updatecablelocationandlength"></a>
### UpdateCableLocationAndLength


<!-- auto-summary:methods:UpdateCableLocationAndLength -->

> **Summary.** Updates cable location and length from current game state.

```cpp
UFUNCTION(BlueprintCallable)
void UpdateCableLocationAndLength();
```

**Target:** a live `AMIARopeBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setup"></a>
### Setup


<!-- auto-summary:methods:Setup -->

> **Summary.** Sets or updates up.

```cpp
UFUNCTION(BlueprintCallable)
void Setup(bool bNewSetup);
```

**Target:** a live `AMIARopeBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bNewSetup` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setunusedrope"></a>
### SetUnusedRope


<!-- auto-summary:methods:SetUnusedRope -->

> **Summary.** Sets or updates unused rope.

```cpp
UFUNCTION(BlueprintCallable)
void SetUnusedRope(bool bNewSetup);
```

**Target:** a live `AMIARopeBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bNewSetup` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setproperlength"></a>
### SetProperLength


<!-- auto-summary:methods:SetProperLength -->

> **Summary.** Sets or updates proper length.

```cpp
UFUNCTION(BlueprintCallable)
void SetProperLength(UMIACableComponent* cable);
```

**Target:** a live `AMIARopeBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `cable` | Input | `UMIACableComponent*` | [UMIACableComponent](MIACableComponent.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-remove"></a>
### Remove


<!-- auto-summary:methods:Remove -->

> **Summary.** Removes from the relevant state or collection.

```cpp
UFUNCTION(BlueprintCallable)
void Remove(bool bImmediate);
```

**Target:** a live `AMIARopeBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bImmediate` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onreleaserope"></a>
### OnReleaseRope


<!-- auto-summary:methods:OnReleaseRope -->

> **Summary.** Handles the release rope event.

```cpp
UFUNCTION(BlueprintCallable)
void OnReleaseRope();
```

**Target:** a live `AMIARopeBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-oncatchrope"></a>
### OnCatchRope


<!-- auto-summary:methods:OnCatchRope -->

> **Summary.** Handles the catch rope event.

```cpp
UFUNCTION(BlueprintCallable)
void OnCatchRope();
```

**Target:** a live `AMIARopeBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getstartendlocation"></a>
### GetStartEndLocation


<!-- auto-summary:methods:GetStartEndLocation -->

> **Summary.** Writes out start loc, out end loc output values.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
void GetStartEndLocation(UMIACableComponent* cable, FVector& outStartLoc, FVector& outEndLoc) const;
```

**Target:** a live `AMIARopeBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `cable` | Input | `UMIACableComponent*` | [UMIACableComponent](MIACableComponent.md) |
| `outStartLoc` | Output reference | `FVector&` | — |
| `outEndLoc` | Output reference | `FVector&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getfirstropelength"></a>
### GetFirstRopeLength


<!-- auto-summary:methods:GetFirstRopeLength -->

> **Summary.** Returns first rope length data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetFirstRopeLength() const;
```

**Target:** a live `AMIARopeBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-enabled"></a>
### Enabled


<!-- auto-summary:methods:Enabled -->

> **Summary.** Enables d behavior.

```cpp
UFUNCTION(BlueprintCallable)
void Enabled(bool bEnable);
```

**Target:** a live `AMIARopeBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bEnable` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-disabled"></a>
### Disabled


<!-- auto-summary:methods:Disabled -->

> **Summary.** Disables d behavior.

```cpp
UFUNCTION(BlueprintCallable)
void Disabled(bool bDisable);
```

**Target:** a live `AMIARopeBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bDisable` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-detachfrom"></a>
### DetachFrom


<!-- auto-summary:methods:DetachFrom -->

> **Summary.** Performs detach from using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void DetachFrom();
```

**Target:** a live `AMIARopeBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-attachto"></a>
### AttachTo


<!-- auto-summary:methods:AttachTo -->

> **Summary.** Performs attach to using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void AttachTo();
```

**Target:** a live `AMIARopeBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### CableFirst


<!-- auto-summary:fields:CableFirst -->

> **Summary.** Reference to the cable first object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIACableComponent* CableFirst;
```

Connected types: [UMIACableComponent](MIACableComponent.md).

### CableMiddle


<!-- auto-summary:fields:CableMiddle -->

> **Summary.** Reference to the cable middle object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIACableComponent* CableMiddle;
```

Connected types: [UMIACableComponent](MIACableComponent.md).

### CableSecond


<!-- auto-summary:fields:CableSecond -->

> **Summary.** Reference to the cable second object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIACableComponent* CableSecond;
```

Connected types: [UMIACableComponent](MIACableComponent.md).

### bGrabbed


<!-- auto-summary:fields:bGrabbed -->

> **Summary.** Boolean flag for grabbed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bGrabbed;
```

### bUpdatedCableLocAndLen


<!-- auto-summary:fields:bUpdatedCableLocAndLen -->

> **Summary.** Boolean flag for updated cable loc and len.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bUpdatedCableLocAndLen;
```

### AttachComponent


<!-- auto-summary:fields:AttachComponent -->

> **Summary.** Reference to the attach component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USceneComponent* AttachComponent;
```

### AttachDummyRope


<!-- auto-summary:fields:AttachDummyRope -->

> **Summary.** Reference to the attach dummy rope object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIACableComponent* AttachDummyRope;
```

Connected types: [UMIACableComponent](MIACableComponent.md).

### PerMaterialLength


<!-- auto-summary:fields:PerMaterialLength -->

> **Summary.** Number or size of per material length.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float PerMaterialLength;
```

### PullRopeClass


<!-- auto-summary:fields:PullRopeClass -->

> **Summary.** Stored pull rope class value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<AMIAPullRope> PullRopeClass;
```

Connected types: [AMIAPullRope](MIAPullRope.md).

### PullRope


<!-- auto-summary:fields:PullRope -->

> **Summary.** Reference to the pull rope object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAPullRope* PullRope;
```

Connected types: [AMIAPullRope](MIAPullRope.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerBase](MIAPlayerBase.md) | property | `RopeActor` |
| [AMIAPlayerBase](MIAPlayerBase.md) | returns | [GetRopeActor](MIAPlayerBase.md#fn-getropeactor) |
