# UIconBaseWidget

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Displays or manages icon base interface elements; extends pause user widget.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.IconBaseWidget">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UIconBaseWidget : public UPauseUserWidget
```

## Inheritance and interfaces

- [UPauseUserWidget](PauseUserWidget.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetIcon](#fn-seticon) | overridable native event; callable |
| [GetIconPosition](#fn-geticonposition) | pure |

<a id="fn-seticon"></a>
### SetIcon


<!-- auto-summary:methods:SetIcon -->

> **Summary.** Sets icon.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool SetIcon(const int32 IconId);
```

**Target:** a live `UIconBaseWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IconId` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-geticonposition"></a>
### GetIconPosition


<!-- auto-summary:methods:GetIconPosition -->

> **Summary.** Returns icon position data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FVector2D GetIconPosition(const int32 IconId);
```

**Target:** a live `UIconBaseWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IconId` | Input | `const int32` | — |
| Return value | Output | `FVector2D` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### TextureSize


<!-- auto-summary:fields:TextureSize -->

> **Summary.** Number or size of texture size.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector2D TextureSize;
```

### StartPosition


<!-- auto-summary:fields:StartPosition -->

> **Summary.** Spatial value for start position.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector2D StartPosition;
```

### MoveAmount


<!-- auto-summary:fields:MoveAmount -->

> **Summary.** Vector value for move amount.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector2D MoveAmount;
```

### IsHorizontal


<!-- auto-summary:fields:IsHorizontal -->

> **Summary.** Boolean value for is horizontal.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool IsHorizontal;
```

### LineIcons


<!-- auto-summary:fields:LineIcons -->

> **Summary.** Numeric value for line icons.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 LineIcons;
```

### ImageRef


<!-- auto-summary:fields:ImageRef -->

> **Summary.** Reference to the image ref object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UImage* ImageRef;
```

### ParameterName


<!-- auto-summary:fields:ParameterName -->

> **Summary.** Stored parameter name value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName ParameterName;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UButtonIconWidget](ButtonIconWidget.md) | inherits | parent / interface |
