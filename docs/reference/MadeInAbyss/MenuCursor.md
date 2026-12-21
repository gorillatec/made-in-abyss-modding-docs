# UMenuCursor

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Displays or manages menu cursor interface elements; extends list cursor.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MenuCursor">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMenuCursor : public UListCursor
```

## Inheritance and interfaces

- [UListCursor](ListCursor.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [IsSelect](#fn-isselect) | pure |
| [InitMenuCursor](#fn-initmenucursor) | callable |

<a id="fn-isselect"></a>
### IsSelect


<!-- auto-summary:methods:IsSelect -->

> **Summary.** Checks the selection mask bit for the requested cursor index.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsSelect(const int32 Index) const;
```

**Target:** a live `UMenuCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initmenucursor"></a>
### InitMenuCursor


<!-- auto-summary:methods:InitMenuCursor -->

> **Summary.** Initializes cursor slots and navigation state from menu items.

```cpp
UFUNCTION(BlueprintCallable)
void InitMenuCursor(const int32 InListSize, const int32 InPageSize, const int32 InSelectBit, const int32 InListIndex);
```

**Target:** a live `UMenuCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InListSize` | Input | `const int32` | — |
| `InPageSize` | Input | `const int32` | — |
| `InSelectBit` | Input | `const int32` | — |
| `InListIndex` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
