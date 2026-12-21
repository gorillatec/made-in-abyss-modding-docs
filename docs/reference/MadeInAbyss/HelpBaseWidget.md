# UHelpBaseWidget

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.HelpBaseWidget">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UHelpBaseWidget : public UConvertKeyboardWidget
```

## Inheritance and interfaces

- [UConvertKeyboardWidget](ConvertKeyboardWidget.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetTextureKind](#fn-settexturekind) | overridable native event; callable |
| [InterpretHelpIconMessage](#fn-interprethelpiconmessage) | callable |
| [ClearHelp](#fn-clearhelp) | Blueprint implementation event; callable |
| [AddIconMessageHelp](#fn-addiconmessagehelp) | Blueprint implementation event; callable |
| [AddHelpText](#fn-addhelptext) | Blueprint implementation event; callable |
| [AddHelpSpacer](#fn-addhelpspacer) | Blueprint implementation event; callable |
| [AddHelpContent](#fn-addhelpcontent) | Blueprint implementation event; callable |
| [AddHelpButtonInteger](#fn-addhelpbuttoninteger) | Blueprint implementation event; callable |
| [AddHelpButton](#fn-addhelpbutton) | Blueprint implementation event; callable |

<a id="fn-settexturekind"></a>
### SetTextureKind

Header line 23 · C++ access: `public` · overridable native event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool SetTextureKind(const EButtonTextureKind InKind);
```

**Target:** a live `UHelpBaseWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InKind` | Input | `const EButtonTextureKind` | [EButtonTextureKind](EButtonTextureKind.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-interprethelpiconmessage"></a>
### InterpretHelpIconMessage

Header line 26 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
TArray<FIconMessageInfomation> InterpretHelpIconMessage(const FString& Message);
```

**Target:** a live `UHelpBaseWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Message` | Input | `const FString&` | — |
| Return value | Output | `TArray<FIconMessageInfomation>` | [FIconMessageInfomation](IconMessageInfomation.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-clearhelp"></a>
### ClearHelp

Header line 29 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void ClearHelp();
```

**Target:** a live `UHelpBaseWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addiconmessagehelp"></a>
### AddIconMessageHelp

Header line 32 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool AddIconMessageHelp(const FString& Message, const float SpaceX, const int32 OffBit);
```

**Target:** a live `UHelpBaseWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Message` | Input | `const FString&` | — |
| `SpaceX` | Input | `const float` | — |
| `OffBit` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addhelptext"></a>
### AddHelpText

Header line 35 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void AddHelpText(const FText& HelpText);
```

**Target:** a live `UHelpBaseWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `HelpText` | Input | `const FText&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addhelpspacer"></a>
### AddHelpSpacer

Header line 38 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void AddHelpSpacer(const float SpaceX);
```

**Target:** a live `UHelpBaseWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `SpaceX` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addhelpcontent"></a>
### AddHelpContent

Header line 41 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool AddHelpContent(const UWidget* Widget);
```

**Target:** a live `UHelpBaseWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Widget` | Input | `const UWidget*` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addhelpbuttoninteger"></a>
### AddHelpButtonInteger

Header line 44 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool AddHelpButtonInteger(const int32 IconId, const bool bNotConv);
```

**Target:** a live `UHelpBaseWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IconId` | Input | `const int32` | — |
| `bNotConv` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addhelpbutton"></a>
### AddHelpButton

Header line 47 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void AddHelpButton(const EButtonIconId ButtonIconId, const bool bNotConv);
```

**Target:** a live `UHelpBaseWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ButtonIconId` | Input | `const EButtonIconId` | [EButtonIconId](EButtonIconId.md) |
| `bNotConv` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### bMainScreen

Header line 15 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bMainScreen;
```

### TextureKind

Header line 18 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EButtonTextureKind TextureKind;
```

Connected types: [EButtonTextureKind](EButtonTextureKind.md).
