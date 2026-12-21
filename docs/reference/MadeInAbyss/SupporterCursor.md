# USupporterCursor

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Displays or manages supporter cursor interface elements; extends box cursor.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.SupporterCursor">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API USupporterCursor : public UBoxCursor
```

## Inheritance and interfaces

- [UBoxCursor](BoxCursor.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetFlag](#fn-setflag) | callable |
| [IsSelect](#fn-isselect) | pure |
| [GetPageMax](#fn-getpagemax) | pure |
| [GetNowPage](#fn-getnowpage) | pure |

<a id="fn-setflag"></a>
### SetFlag


<!-- auto-summary:methods:SetFlag -->

> **Summary.** Sets flag.

```cpp
UFUNCTION(BlueprintCallable)
void SetFlag(const int32 Index, const bool bOnOff);
```

**Target:** a live `USupporterCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| `bOnOff` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isselect"></a>
### IsSelect


<!-- auto-summary:methods:IsSelect -->

> **Summary.** Checks whether the indexed supporter is selected.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsSelect(const int32 Index) const;
```

**Target:** a live `USupporterCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getpagemax"></a>
### GetPageMax


<!-- auto-summary:methods:GetPageMax -->

> **Summary.** Returns number of pages.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetPageMax() const;
```

**Target:** a live `USupporterCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getnowpage"></a>
### GetNowPage


<!-- auto-summary:methods:GetNowPage -->

> **Summary.** Returns current page.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetNowPage() const;
```

**Target:** a live `USupporterCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Flags


<!-- auto-summary:fields:Flags -->

> **Summary.** Collection of flags values.

```cpp
UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint32> Flags;
```
