# UMIAOptionControl

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines option control gameplay or editor data and behavior.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAOptionControl">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAOptionControl : public UObject
```

## Inheritance and interfaces

- `UObject` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [UpdateOptionValue](#fn-updateoptionvalue) | callable |
| [UpdateDisplayLanguage](#fn-updatedisplaylanguage) | callable |
| [SetOptionValue](#fn-setoptionvalue) | callable |
| [ReturnOptionsToDefalut](#fn-returnoptionstodefalut) | callable |
| [Initialize](#fn-initialize) | callable |
| [GetResolutionPlateInfo](#fn-getresolutionplateinfo) | callable |
| [GetPlateKindFromItem](#fn-getplatekindfromitem) | pure |
| [GetPlateInfoFromItem](#fn-getplateinfofromitem) | callable |
| [GetOptionValue](#fn-getoptionvalue) | pure |
| [GetOptionItem](#fn-getoptionitem) | pure |
| [GetOptionCategoryItems](#fn-getoptioncategoryitems) | pure |
| [GetKeyConfigPlateInfo](#fn-getkeyconfigplateinfo) | callable |
| [GetDisplayLanguagePlateInfo](#fn-getdisplaylanguageplateinfo) | callable |
| [DecideOptionValue](#fn-decideoptionvalue) | callable |
| [ClosedReflect](#fn-closedreflect) | callable |
| [CheckOptionValue](#fn-checkoptionvalue) | pure |
| [CheckKeyConfigValue](#fn-checkkeyconfigvalue) | pure |
| [ChangeKeyConfig](#fn-changekeyconfig) | callable |
| [CanChangeKeyConfig](#fn-canchangekeyconfig) | pure |

<a id="fn-updateoptionvalue"></a>
### UpdateOptionValue


<!-- auto-summary:methods:UpdateOptionValue -->

> **Summary.** Updates option value.

```cpp
UFUNCTION(BlueprintCallable)
void UpdateOptionValue(const EOptionItem Item, const int32 Value);
```

**Target:** a live `UMIAOptionControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Item` | Input | `const EOptionItem` | [EOptionItem](EOptionItem.md) |
| `Value` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-updatedisplaylanguage"></a>
### UpdateDisplayLanguage


<!-- auto-summary:methods:UpdateDisplayLanguage -->

> **Summary.** Sets the selected display language and refreshes the active interface culture.

```cpp
UFUNCTION(BlueprintCallable)
void UpdateDisplayLanguage(const int32 Value);
```

**Target:** a live `UMIAOptionControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Value` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setoptionvalue"></a>
### SetOptionValue


<!-- auto-summary:methods:SetOptionValue -->

> **Summary.** Sets option value.

```cpp
UFUNCTION(BlueprintCallable)
void SetOptionValue(UPARAM(Ref) FMIAOption& Option, const EOptionItem Item, const int32 Value);
```

**Target:** a live `UMIAOptionControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Option` | Input reference (UPARAM Ref) | `FMIAOption&` | [FMIAOption](MIAOption.md) |
| `Item` | Input | `const EOptionItem` | [EOptionItem](EOptionItem.md) |
| `Value` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-returnoptionstodefalut"></a>
### ReturnOptionsToDefalut


<!-- auto-summary:methods:ReturnOptionsToDefalut -->

> **Summary.** Returns options to defalut.

```cpp
UFUNCTION(BlueprintCallable)
void ReturnOptionsToDefalut(UPARAM(Ref) FMIAOption& Option, const int32 Index);
```

**Target:** a live `UMIAOptionControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Option` | Input reference (UPARAM Ref) | `FMIAOption&` | [FMIAOption](MIAOption.md) |
| `Index` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initialize"></a>
### Initialize


<!-- auto-summary:methods:Initialize -->

> **Summary.** Initializes the option control state.

```cpp
UFUNCTION(BlueprintCallable)
void Initialize(const bool bInCallTitle);
```

**Target:** a live `UMIAOptionControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bInCallTitle` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getresolutionplateinfo"></a>
### GetResolutionPlateInfo


<!-- auto-summary:methods:GetResolutionPlateInfo -->

> **Summary.** Writes the kind, value.

```cpp
UFUNCTION(BlueprintCallable)
void GetResolutionPlateInfo(const FMIAOption& Option, EOptionPlateKind& Kind, TArray<FString>& Texts, int32& Value);
```

**Target:** a live `UMIAOptionControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Option` | Input | `const FMIAOption&` | [FMIAOption](MIAOption.md) |
| `Kind` | Output reference | `EOptionPlateKind&` | [EOptionPlateKind](EOptionPlateKind.md) |
| `Texts` | Output reference | `TArray<FString>&` | — |
| `Value` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getplatekindfromitem"></a>
### GetPlateKindFromItem


<!-- auto-summary:methods:GetPlateKindFromItem -->

> **Summary.** Returns plate kind from item.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
EOptionPlateKind GetPlateKindFromItem(const EOptionItem Item) const;
```

**Target:** a live `UMIAOptionControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Item` | Input | `const EOptionItem` | [EOptionItem](EOptionItem.md) |
| Return value | Output | `EOptionPlateKind` | [EOptionPlateKind](EOptionPlateKind.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getplateinfofromitem"></a>
### GetPlateInfoFromItem


<!-- auto-summary:methods:GetPlateInfoFromItem -->

> **Summary.** Writes the kind, value.

```cpp
UFUNCTION(BlueprintCallable)
void GetPlateInfoFromItem(const FMIAOption& Option, const EOptionItem Item, EOptionPlateKind& Kind, int32& Value, int32& Step);
```

**Target:** a live `UMIAOptionControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Option` | Input | `const FMIAOption&` | [FMIAOption](MIAOption.md) |
| `Item` | Input | `const EOptionItem` | [EOptionItem](EOptionItem.md) |
| `Kind` | Output reference | `EOptionPlateKind&` | [EOptionPlateKind](EOptionPlateKind.md) |
| `Value` | Output reference | `int32&` | — |
| `Step` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getoptionvalue"></a>
### GetOptionValue


<!-- auto-summary:methods:GetOptionValue -->

> **Summary.** Returns option value.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetOptionValue(const FMIAOption& Option, const EOptionItem Item) const;
```

**Target:** a live `UMIAOptionControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Option` | Input | `const FMIAOption&` | [FMIAOption](MIAOption.md) |
| `Item` | Input | `const EOptionItem` | [EOptionItem](EOptionItem.md) |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getoptionitem"></a>
### GetOptionItem


<!-- auto-summary:methods:GetOptionItem -->

> **Summary.** Uses the existing SDK category list with the native zero-enum fallback.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
EOptionItem GetOptionItem(const EOptionCategory Category, const int32 Index) const;
```

**Target:** a live `UMIAOptionControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Category` | Input | `const EOptionCategory` | [EOptionCategory](EOptionCategory.md) |
| `Index` | Input | `const int32` | — |
| Return value | Output | `EOptionItem` | [EOptionItem](EOptionItem.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getoptioncategoryitems"></a>
### GetOptionCategoryItems


<!-- auto-summary:methods:GetOptionCategoryItems -->

> **Summary.** Returns result.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
TArray<EOptionItem> GetOptionCategoryItems(const EOptionCategory Category) const;
```

**Target:** a live `UMIAOptionControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Category` | Input | `const EOptionCategory` | [EOptionCategory](EOptionCategory.md) |
| Return value | Output | `TArray<EOptionItem>` | [EOptionItem](EOptionItem.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getkeyconfigplateinfo"></a>
### GetKeyConfigPlateInfo


<!-- auto-summary:methods:GetKeyConfigPlateInfo -->

> **Summary.** Returns key config plate info.

```cpp
UFUNCTION(BlueprintCallable)
void GetKeyConfigPlateInfo(const EOptionItem Item, int32& PadIconId, int32& KeyIconId);
```

**Target:** a live `UMIAOptionControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Item` | Input | `const EOptionItem` | [EOptionItem](EOptionItem.md) |
| `PadIconId` | Output reference | `int32&` | — |
| `KeyIconId` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getdisplaylanguageplateinfo"></a>
### GetDisplayLanguagePlateInfo


<!-- auto-summary:methods:GetDisplayLanguagePlateInfo -->

> **Summary.** Writes the kind, value.

```cpp
UFUNCTION(BlueprintCallable)
void GetDisplayLanguagePlateInfo(const FMIAOption& Option, EOptionPlateKind& Kind, TArray<int32>& Langs, int32& Value);
```

**Target:** a live `UMIAOptionControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Option` | Input | `const FMIAOption&` | [FMIAOption](MIAOption.md) |
| `Kind` | Output reference | `EOptionPlateKind&` | [EOptionPlateKind](EOptionPlateKind.md) |
| `Langs` | Output reference | `TArray<int32>&` | — |
| `Value` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-decideoptionvalue"></a>
### DecideOptionValue


<!-- auto-summary:methods:DecideOptionValue -->

> **Summary.** Always returns false.

```cpp
UFUNCTION(BlueprintCallable)
bool DecideOptionValue(const EOptionItem Item);
```

**Target:** a live `UMIAOptionControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Item` | Input | `const EOptionItem` | [EOptionItem](EOptionItem.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-closedreflect"></a>
### ClosedReflect


<!-- auto-summary:methods:ClosedReflect -->

> **Summary.** Handles closed reflect.

```cpp
UFUNCTION(BlueprintCallable)
void ClosedReflect(const FMIAOption& Option);
```

**Target:** a live `UMIAOptionControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Option` | Input | `const FMIAOption&` | [FMIAOption](MIAOption.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-checkoptionvalue"></a>
### CheckOptionValue


<!-- auto-summary:methods:CheckOptionValue -->

> **Summary.** Checks option value.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool CheckOptionValue(const FMIAOption& LOption, const FMIAOption& ROption, const EOptionItem Item) const;
```

**Target:** a live `UMIAOptionControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `LOption` | Input | `const FMIAOption&` | [FMIAOption](MIAOption.md) |
| `ROption` | Input | `const FMIAOption&` | [FMIAOption](MIAOption.md) |
| `Item` | Input | `const EOptionItem` | [EOptionItem](EOptionItem.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-checkkeyconfigvalue"></a>
### CheckKeyConfigValue


<!-- auto-summary:methods:CheckKeyConfigValue -->

> **Summary.** Checks key config value.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool CheckKeyConfigValue(FMIAInputMapping InputMapping, const EOptionItem Item) const;
```

**Target:** a live `UMIAOptionControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InputMapping` | Input | `FMIAInputMapping` | [FMIAInputMapping](MIAInputMapping.md) |
| `Item` | Input | `const EOptionItem` | [EOptionItem](EOptionItem.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-changekeyconfig"></a>
### ChangeKeyConfig


<!-- auto-summary:methods:ChangeKeyConfig -->

> **Summary.** Changes key config.

```cpp
UFUNCTION(BlueprintCallable)
bool ChangeKeyConfig(const EOptionItem Item, const FKey InKey);
```

**Target:** a live `UMIAOptionControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Item` | Input | `const EOptionItem` | [EOptionItem](EOptionItem.md) |
| `InKey` | Input | `const FKey` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canchangekeyconfig"></a>
### CanChangeKeyConfig


<!-- auto-summary:methods:CanChangeKeyConfig -->

> **Summary.** The item is unused.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool CanChangeKeyConfig(const EOptionItem Item, const bool bGamePad) const;
```

**Target:** a live `UMIAOptionControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Item` | Input | `const EOptionItem` | [EOptionItem](EOptionItem.md) |
| `bGamePad` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### bCallTitle


<!-- auto-summary:fields:bCallTitle -->

> **Summary.** Boolean flag for call title.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bCallTitle;
```

### ResolutionTexts


<!-- auto-summary:fields:ResolutionTexts -->

> **Summary.** Collection of resolution texts values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FString> ResolutionTexts;
```

### ResolutionValues


<!-- auto-summary:fields:ResolutionValues -->

> **Summary.** Collection of resolution values values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FVector2D> ResolutionValues;
```

### DisplayLanguages


<!-- auto-summary:fields:DisplayLanguages -->

> **Summary.** Collection of display languages values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<int32> DisplayLanguages;
```
