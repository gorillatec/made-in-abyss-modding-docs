# UMIAOptionControl

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 34 · C++ access: `public` · callable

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

Header line 37 · C++ access: `public` · callable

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

Header line 40 · C++ access: `public` · callable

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

Header line 43 · C++ access: `public` · callable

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

Header line 46 · C++ access: `public` · callable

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

Header line 49 · C++ access: `public` · callable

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

Header line 52 · C++ access: `public` · pure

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

Header line 55 · C++ access: `public` · callable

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

Header line 58 · C++ access: `public` · pure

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

Header line 61 · C++ access: `public` · pure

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

Header line 64 · C++ access: `public` · pure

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

Header line 67 · C++ access: `public` · callable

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

Header line 70 · C++ access: `public` · callable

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

Header line 73 · C++ access: `public` · callable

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

Header line 76 · C++ access: `public` · callable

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

Header line 79 · C++ access: `public` · pure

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

Header line 82 · C++ access: `public` · pure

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

Header line 85 · C++ access: `public` · callable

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

Header line 88 · C++ access: `public` · pure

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

Header line 18 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bCallTitle;
```

### ResolutionTexts

Header line 22 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FString> ResolutionTexts;
```

### ResolutionValues

Header line 25 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FVector2D> ResolutionValues;
```

### DisplayLanguages

Header line 28 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<int32> DisplayLanguages;
```
