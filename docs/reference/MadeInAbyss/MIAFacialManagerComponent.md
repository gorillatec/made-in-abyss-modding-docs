# UMIAFacialManagerComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAFacialManagerComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAFacialManagerComponent : public UActorComponent, public IMIAGameplayTagsNotify
```

## Inheritance and interfaces

- `UActorComponent` (engine/external)
- [IMIAGameplayTagsNotify](MIAGameplayTagsNotify.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [StopPresetForCinema](#fn-stoppresetforcinema) | callable |
| [StopPreset](#fn-stoppreset) | callable |
| [PlayPresetForCinema](#fn-playpresetforcinema) | callable |
| [DebugPrint](#fn-debugprint) | callable |
| [BP_PlayPreset](#fn-bp_playpreset) | callable |

<a id="fn-stoppresetforcinema"></a>
### StopPresetForCinema

Header line 32 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void StopPresetForCinema();
```

**Target:** a live `UMIAFacialManagerComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-stoppreset"></a>
### StopPreset

Header line 35 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void StopPreset(const FGameplayTag presetTag);
```

**Target:** a live `UMIAFacialManagerComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `presetTag` | Input | `const FGameplayTag` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playpresetforcinema"></a>
### PlayPresetForCinema

Header line 38 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void PlayPresetForCinema();
```

**Target:** a live `UMIAFacialManagerComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-debugprint"></a>
### DebugPrint

Header line 41 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void DebugPrint();
```

**Target:** a live `UMIAFacialManagerComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_playpreset"></a>
### BP_PlayPreset

Header line 44 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void BP_PlayPreset(const FGameplayTag presetTag);
```

**Target:** a live `UMIAFacialManagerComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `presetTag` | Input | `const FGameplayTag` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### FacialPresetDataSet

Header line 16 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAFacialPresetDataSet* FacialPresetDataSet;
```

Connected types: [UMIAFacialPresetDataSet](MIAFacialPresetDataSet.md).

### OverridePresets

Header line 19 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<FGameplayTag, FMIAFacialPresetData> OverridePresets;
```

Connected types: [FMIAFacialPresetData](MIAFacialPresetData.md).

### PresetTagStringForCinema

Header line 22 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
FString PresetTagStringForCinema;
```

### ActiveInstances

Header line 26 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<UMIAFacialInstance*> ActiveInstances;
```

Connected types: [UMIAFacialInstance](MIAFacialInstance.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAAISupporterBase](MIAAISupporterBase.md) | property | `FacialManagerComponent` |
| [AMIAPhantomActor](MIAPhantomActor.md) | property | `FacialManagerComponent` |
| [AMIASeekerBase](MIASeekerBase.md) | property | `FacialManagerComponent` |
| [UMIACharacterInterface](MIACharacterInterface.md) | returns | [GetFacialManagerComponent](MIACharacterInterface.md#fn-getfacialmanagercomponent) |
