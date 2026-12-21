# UButtonIconWidget

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Displays or manages button icon interface elements; extends icon base widget.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.ButtonIconWidget">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UButtonIconWidget : public UIconBaseWidget
```

## Inheritance and interfaces

- [UIconBaseWidget](IconBaseWidget.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetTextureKind](#fn-settexturekind) | overridable native event; callable |
| [SetPlatformPC](#fn-setplatformpc) | callable |
| [SetPadButtonIconWithConvFlag](#fn-setpadbuttoniconwithconvflag) | Blueprint implementation event; callable |
| [SetPadButtonIcon](#fn-setpadbuttonicon) | Blueprint implementation event; callable |
| [SetDecidedRR](#fn-setdecidedrr) | callable |
| [SetButtonIconSize](#fn-setbuttoniconsize) | Blueprint implementation event; callable |
| [GetButtonIconWidth](#fn-getbuttoniconwidth) | Blueprint implementation event; callable |
| [DirectIconId](#fn-directiconid) | Blueprint implementation event; callable |
| [ConvertSpriteIdFromButtonId](#fn-convertspriteidfrombuttonid) | callable |
| [ConvertCommonButtonId](#fn-convertcommonbuttonid) | callable |

<a id="fn-settexturekind"></a>
### SetTextureKind


<!-- auto-summary:methods:SetTextureKind -->

> **Summary.** Sets texture kind.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool SetTextureKind(const EButtonTextureKind InKind);
```

**Target:** a live `UButtonIconWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InKind` | Input | `const EButtonTextureKind` | [EButtonTextureKind](EButtonTextureKind.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setplatformpc"></a>
### SetPlatformPC


<!-- auto-summary:methods:SetPlatformPC -->

> **Summary.** Records whether the current platform is PC for button icon selection.

```cpp
UFUNCTION(BlueprintCallable)
void SetPlatformPC();
```

**Target:** a live `UButtonIconWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setpadbuttoniconwithconvflag"></a>
### SetPadButtonIconWithConvFlag


<!-- auto-summary:methods:SetPadButtonIconWithConvFlag -->

> **Summary.** Sets or updates pad button icon with conv flag.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool SetPadButtonIconWithConvFlag(const EButtonIconId IconId, const bool bNotConv);
```

**Target:** a live `UButtonIconWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IconId` | Input | `const EButtonIconId` | [EButtonIconId](EButtonIconId.md) |
| `bNotConv` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setpadbuttonicon"></a>
### SetPadButtonIcon


<!-- auto-summary:methods:SetPadButtonIcon -->

> **Summary.** Sets or updates pad button icon.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool SetPadButtonIcon(const EButtonIconId IconId);
```

**Target:** a live `UButtonIconWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IconId` | Input | `const EButtonIconId` | [EButtonIconId](EButtonIconId.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setdecidedrr"></a>
### SetDecidedRR


<!-- auto-summary:methods:SetDecidedRR -->

> **Summary.** Reads the current OK and Cancel button preference into the widget.

```cpp
UFUNCTION(BlueprintCallable)
void SetDecidedRR();
```

**Target:** a live `UButtonIconWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setbuttoniconsize"></a>
### SetButtonIconSize


<!-- auto-summary:methods:SetButtonIconSize -->

> **Summary.** Sets or updates button icon size.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool SetButtonIconSize(const float InScale);
```

**Target:** a live `UButtonIconWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InScale` | Input | `const float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getbuttoniconwidth"></a>
### GetButtonIconWidth


<!-- auto-summary:methods:GetButtonIconWidth -->

> **Summary.** Returns button icon width data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
float GetButtonIconWidth(const EButtonIconId IconId);
```

**Target:** a live `UButtonIconWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IconId` | Input | `const EButtonIconId` | [EButtonIconId](EButtonIconId.md) |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-directiconid"></a>
### DirectIconId


<!-- auto-summary:methods:DirectIconId -->

> **Summary.** Performs direct icon identifier using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool DirectIconId(const int32 ID);
```

**Target:** a live `UButtonIconWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-convertspriteidfrombuttonid"></a>
### ConvertSpriteIdFromButtonId


<!-- auto-summary:methods:ConvertSpriteIdFromButtonId -->

> **Summary.** Converts sprite id from button id.

```cpp
UFUNCTION(BlueprintCallable)
int32 ConvertSpriteIdFromButtonId(const EButtonIconId ButtonId, const bool bNotConv);
```

**Target:** a live `UButtonIconWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ButtonId` | Input | `const EButtonIconId` | [EButtonIconId](EButtonIconId.md) |
| `bNotConv` | Input | `const bool` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-convertcommonbuttonid"></a>
### ConvertCommonButtonId


<!-- auto-summary:methods:ConvertCommonButtonId -->

> **Summary.** Maps OK and Cancel between the selected confirm and cancel buttons.

```cpp
UFUNCTION(BlueprintCallable)
int32 ConvertCommonButtonId(const EButtonIconId ButtonId);
```

**Target:** a live `UButtonIconWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ButtonId` | Input | `const EButtonIconId` | [EButtonIconId](EButtonIconId.md) |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### ButtonIconId


<!-- auto-summary:fields:ButtonIconId -->

> **Summary.** Identifier for button icon.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EButtonIconId ButtonIconId;
```

Connected types: [EButtonIconId](EButtonIconId.md).

### SprtIconId


<!-- auto-summary:fields:SprtIconId -->

> **Summary.** Identifier for sprt icon.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 SprtIconId;
```

### bIsDecideRR


<!-- auto-summary:fields:bIsDecideRR -->

> **Summary.** Indicates whether the object is marked decide rr.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsDecideRR;
```

### bPlatformPC


<!-- auto-summary:fields:bPlatformPC -->

> **Summary.** Boolean flag for platform pc.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bPlatformPC;
```

### TextureKind


<!-- auto-summary:fields:TextureKind -->

> **Summary.** Category or mode used for texture kind.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EButtonTextureKind TextureKind;
```

Connected types: [EButtonTextureKind](EButtonTextureKind.md).

### ImageSize


<!-- auto-summary:fields:ImageSize -->

> **Summary.** Number or size of image size.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector2D ImageSize;
```

### bMainScreen


<!-- auto-summary:fields:bMainScreen -->

> **Summary.** Boolean flag for main screen.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bMainScreen;
```

### bNotConvert


<!-- auto-summary:fields:bNotConvert -->

> **Summary.** Boolean flag for not convert.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bNotConvert;
```

### bFixedButton


<!-- auto-summary:fields:bFixedButton -->

> **Summary.** Boolean flag for fixed button.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bFixedButton;
```

### bQTEButton


<!-- auto-summary:fields:bQTEButton -->

> **Summary.** Boolean flag for Quick Time Event button.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bQTEButton;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UTextLineWidget](TextLineWidget.md) | property | `PadIconWidget` |
