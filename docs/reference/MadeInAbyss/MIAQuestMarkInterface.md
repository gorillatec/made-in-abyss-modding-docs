# UMIAQuestMarkInterface

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Interface · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines quest mark interface gameplay or editor data and behavior; extends interface.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAQuestMarkInterface">Open this type in the interactive class reference</a>

```cpp
class UMIAQuestMarkInterface : public UInterface
class IMIAQuestMarkInterface : public IInterface
```

## Inheritance and interfaces

- `UInterface` (engine/external)
- `IInterface` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetNumber](#fn-setnumber) | overridable native event; callable |
| [SetMarkRisingLoad](#fn-setmarkrisingload) | overridable native event; callable |

<a id="fn-setnumber"></a>
### SetNumber


<!-- auto-summary:methods:SetNumber -->

> **Summary.** Sets or updates number.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void SetNumber(const int32 Number);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Number` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setmarkrisingload"></a>
### SetMarkRisingLoad


<!-- auto-summary:methods:SetMarkRisingLoad -->

> **Summary.** Sets or updates mark rising load.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void SetMarkRisingLoad(const bool bFlag);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bFlag` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerController](MIAPlayerController.md) | inherits | parent / interface |
