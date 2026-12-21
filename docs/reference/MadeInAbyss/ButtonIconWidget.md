# UButtonIconWidget

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 45 · C++ access: `public` · overridable native event; callable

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

Header line 48 · C++ access: `public` · callable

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

Header line 51 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 54 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 57 · C++ access: `public` · callable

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

Header line 60 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 63 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 66 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 69 · C++ access: `public` · callable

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

Header line 72 · C++ access: `public` · callable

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

Header line 13 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EButtonIconId ButtonIconId;
```

Connected types: [EButtonIconId](EButtonIconId.md).

### SprtIconId

Header line 16 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 SprtIconId;
```

### bIsDecideRR

Header line 19 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsDecideRR;
```

### bPlatformPC

Header line 22 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bPlatformPC;
```

### TextureKind

Header line 25 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EButtonTextureKind TextureKind;
```

Connected types: [EButtonTextureKind](EButtonTextureKind.md).

### ImageSize

Header line 28 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector2D ImageSize;
```

### bMainScreen

Header line 31 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bMainScreen;
```

### bNotConvert

Header line 34 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bNotConvert;
```

### bFixedButton

Header line 37 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bFixedButton;
```

### bQTEButton

Header line 40 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bQTEButton;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UTextLineWidget](TextLineWidget.md) | property | `PadIconWidget` |
