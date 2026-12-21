# AMIARopeBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 48 · C++ access: `public` · callable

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

Header line 51 · C++ access: `public` · callable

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

Header line 54 · C++ access: `public` · callable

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

Header line 57 · C++ access: `public` · callable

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

Header line 60 · C++ access: `public` · callable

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

Header line 63 · C++ access: `public` · callable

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

Header line 66 · C++ access: `public` · callable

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

Header line 69 · C++ access: `public` · callable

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

Header line 72 · C++ access: `public` · pure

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

Header line 75 · C++ access: `public` · pure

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

Header line 78 · C++ access: `public` · callable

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

Header line 81 · C++ access: `public` · callable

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

Header line 84 · C++ access: `public` · callable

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

Header line 87 · C++ access: `public` · callable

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

Header line 16 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIACableComponent* CableFirst;
```

Connected types: [UMIACableComponent](MIACableComponent.md).

### CableMiddle

Header line 19 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIACableComponent* CableMiddle;
```

Connected types: [UMIACableComponent](MIACableComponent.md).

### CableSecond

Header line 22 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIACableComponent* CableSecond;
```

Connected types: [UMIACableComponent](MIACableComponent.md).

### bGrabbed

Header line 25 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bGrabbed;
```

### bUpdatedCableLocAndLen

Header line 28 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bUpdatedCableLocAndLen;
```

### AttachComponent

Header line 31 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USceneComponent* AttachComponent;
```

### AttachDummyRope

Header line 34 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIACableComponent* AttachDummyRope;
```

Connected types: [UMIACableComponent](MIACableComponent.md).

### PerMaterialLength

Header line 37 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float PerMaterialLength;
```

### PullRopeClass

Header line 40 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<AMIAPullRope> PullRopeClass;
```

Connected types: [AMIAPullRope](MIAPullRope.md).

### PullRope

Header line 43 · C++ `public` · read/write in Blueprint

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
