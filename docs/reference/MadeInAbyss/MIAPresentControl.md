# UMIAPresentControl

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAPresentControl">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAPresentControl : public UObject
```

## Inheritance and interfaces

- `UObject` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [Initialize](#fn-initialize) | callable |
| [GetItems](#fn-getitems) | callable |
| [GetCarryEquipSlot](#fn-getcarryequipslot) | pure |
| [DeleteItem](#fn-deleteitem) | callable |

<a id="fn-initialize"></a>
### Initialize

Header line 16 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void Initialize(UMIACharacterStatus* InStatus, UObject* InBackPack, const bool bInIsAbys);
```

**Target:** a live `UMIAPresentControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InStatus` | Input | `UMIACharacterStatus*` | [UMIACharacterStatus](MIACharacterStatus.md) |
| `InBackPack` | Input | `UObject*` | — |
| `bInIsAbys` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getitems"></a>
### GetItems

Header line 19 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
TArray<FMIAMenuItemInfo> GetItems(const EItemKind InKind, const int32 InWork);
```

**Target:** a live `UMIAPresentControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InKind` | Input | `const EItemKind` | [EItemKind](EItemKind.md) |
| `InWork` | Input | `const int32` | — |
| Return value | Output | `TArray<FMIAMenuItemInfo>` | [FMIAMenuItemInfo](MIAMenuItemInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcarryequipslot"></a>
### GetCarryEquipSlot

Header line 22 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetCarryEquipSlot(const int32 ItemId) const;
```

**Target:** a live `UMIAPresentControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemId` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-deleteitem"></a>
### DeleteItem

Header line 25 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool DeleteItem(const FMIAMenuItemInfo& InItem);
```

**Target:** a live `UMIAPresentControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InItem` | Input | `const FMIAMenuItemInfo&` | [FMIAMenuItemInfo](MIAMenuItemInfo.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
