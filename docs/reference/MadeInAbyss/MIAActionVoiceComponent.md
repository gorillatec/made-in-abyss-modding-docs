# UMIAActionVoiceComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAActionVoiceComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAActionVoiceComponent : public UActorComponent
```

## Inheritance and interfaces

- `UActorComponent` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [StopVoice](#fn-stopvoice) | callable |
| [PlayVoice2D](#fn-playvoice2d) | callable |
| [PlayVoice](#fn-playvoice) | callable |
| [PlayLotVoice](#fn-playlotvoice) | callable |
| [Load](#fn-load) | callable |
| [GetSupportVoice](#fn-getsupportvoice) | callable |

<a id="fn-stopvoice"></a>
### StopVoice

Header line 26 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void StopVoice();
```

**Target:** a live `UMIAActionVoiceComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playvoice2d"></a>
### PlayVoice2D

Header line 29 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
UAudioComponent* PlayVoice2D(const uint8 VoiceNo);
```

**Target:** a live `UMIAActionVoiceComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `VoiceNo` | Input | `const uint8` | — |
| Return value | Output | `UAudioComponent*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playvoice"></a>
### PlayVoice

Header line 32 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
UAudioComponent* PlayVoice(const uint8 VoiceNo, const uint8 Priority);
```

**Target:** a live `UMIAActionVoiceComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `VoiceNo` | Input | `const uint8` | — |
| `Priority` | Input | `const uint8` | — |
| Return value | Output | `UAudioComponent*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playlotvoice"></a>
### PlayLotVoice

Header line 35 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void PlayLotVoice(ESupporterVoiceKind Kind);
```

**Target:** a live `UMIAActionVoiceComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `ESupporterVoiceKind` | [ESupporterVoiceKind](ESupporterVoiceKind.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-load"></a>
### Load

Header line 38 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void Load();
```

**Target:** a live `UMIAActionVoiceComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsupportvoice"></a>
### GetSupportVoice

Header line 42 · C++ access: `private` · callable

```cpp
UFUNCTION(BlueprintCallable)
int32 GetSupportVoice(ESupporterVoiceKind Kind, uint8& LinkVoiceNo);
```

**Target:** a live `UMIAActionVoiceComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `ESupporterVoiceKind` | [ESupporterVoiceKind](ESupporterVoiceKind.md) |
| `LinkVoiceNo` | Output reference | `uint8&` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### VoiceBank

Header line 15 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 VoiceBank;
```

### VoiceSoundAsset

Header line 18 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
USoundCue* VoiceSoundAsset;
```

### VoiceStack

Header line 21 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAVoiceStackInfo> VoiceStack;
```

Connected types: [FMIAVoiceStackInfo](MIAVoiceStackInfo.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIACharacterBase](MIACharacterBase.md) | property | `ActionVoiceComponent` |
