# UCostumeCursor

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Displays or manages costume cursor interface elements.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.CostumeCursor">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UCostumeCursor : public UObject
```

## Inheritance and interfaces

- `UObject` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [Update](#fn-update) | callable |
| [PrevSlot](#fn-prevslot) | callable |
| [PrevPart](#fn-prevpart) | callable |
| [NextSlot](#fn-nextslot) | callable |
| [NextPart](#fn-nextpart) | callable |
| [Initialize](#fn-initialize) | callable |
| [GetFocus](#fn-getfocus) | pure |

<a id="fn-update"></a>
### Update


<!-- auto-summary:methods:Update -->

> **Summary.** Replaces the costume cursor’s equipment data with the supplied costume.

```cpp
UFUNCTION(BlueprintCallable)
void Update(const FMIAEquipCostume InCostume);
```

**Target:** a live `UCostumeCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InCostume` | Input | `const FMIAEquipCostume` | [FMIAEquipCostume](MIAEquipCostume.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-prevslot"></a>
### PrevSlot


<!-- auto-summary:methods:PrevSlot -->

> **Summary.** Moves to the previous slot.

```cpp
UFUNCTION(BlueprintCallable)
bool PrevSlot(const bool IsLoop);
```

**Target:** a live `UCostumeCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IsLoop` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-prevpart"></a>
### PrevPart


<!-- auto-summary:methods:PrevPart -->

> **Summary.** Moves to the previous part.

```cpp
UFUNCTION(BlueprintCallable)
bool PrevPart(const bool IsLoop);
```

**Target:** a live `UCostumeCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IsLoop` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-nextslot"></a>
### NextSlot


<!-- auto-summary:methods:NextSlot -->

> **Summary.** Moves to the next slot.

```cpp
UFUNCTION(BlueprintCallable)
bool NextSlot(const bool IsLoop);
```

**Target:** a live `UCostumeCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IsLoop` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-nextpart"></a>
### NextPart


<!-- auto-summary:methods:NextPart -->

> **Summary.** Moves to the next part.

```cpp
UFUNCTION(BlueprintCallable)
bool NextPart(const bool IsLoop);
```

**Target:** a live `UCostumeCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IsLoop` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initialize"></a>
### Initialize


<!-- auto-summary:methods:Initialize -->

> **Summary.** Initializes the costume cursor state.

```cpp
UFUNCTION(BlueprintCallable)
void Initialize(const FMIAEquipCostume InCostume, const bool bSelRuck);
```

**Target:** a live `UCostumeCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InCostume` | Input | `const FMIAEquipCostume` | [FMIAEquipCostume](MIAEquipCostume.md) |
| `bSelRuck` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getfocus"></a>
### GetFocus


<!-- auto-summary:methods:GetFocus -->

> **Summary.** Writes the costume part, accessory slot index.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
void GetFocus(ECostumePart& OutPart, int32& OutIndex);
```

**Target:** a live `UCostumeCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OutPart` | Output reference | `ECostumePart&` | [ECostumePart](ECostumePart.md) |
| `OutIndex` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
