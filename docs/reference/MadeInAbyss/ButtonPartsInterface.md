# UButtonPartsInterface

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Interface · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines button parts interface gameplay or editor data and behavior; extends interface.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.ButtonPartsInterface">Open this type in the interactive class reference</a>

```cpp
class UButtonPartsInterface : public UInterface
class IButtonPartsInterface : public IInterface
```

## Inheritance and interfaces

- `UInterface` (engine/external)
- `IInterface` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [ReflectButtonParts](#fn-reflectbuttonparts) | overridable native event; callable |

<a id="fn-reflectbuttonparts"></a>
### ReflectButtonParts


<!-- auto-summary:methods:ReflectButtonParts -->

> **Summary.** Performs reflect button parts using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool ReflectButtonParts();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAGimmickBase](MIAGimmickBase.md) | inherits | parent / interface |
| [AMIAPlayerController](MIAPlayerController.md) | inherits | parent / interface |
| [UMIAGimmickInteractionComponent](MIAGimmickInteractionComponent.md) | inherits | parent / interface |
