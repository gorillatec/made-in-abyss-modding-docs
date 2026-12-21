# UForcePointDataProvider

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Interface · CascadeExtensionPlugin** · Source header

<!-- auto-summary:class -->

> **Summary.** Interface supplying particle force-point settings.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FCascadeExtensionPlugin.ForcePointDataProvider">Open this type in the interactive class reference</a>

```cpp
class CASCADEEXTENSIONPLUGIN_API UForcePointDataProvider : public UInterface
class CASCADEEXTENSIONPLUGIN_API IForcePointDataProvider : public IInterface
```

## Inheritance and interfaces

- `UInterface` (engine/external)
- `IInterface` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [GetForcePoints](#fn-getforcepoints) | overridable native event; pure (UE4 const/output rule) |

<a id="fn-getforcepoints"></a>
### GetForcePoints


<!-- auto-summary:methods:GetForcePoints -->

> **Summary.** Returns force-point positions and weighting settings.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
FForcePoints GetForcePoints() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FForcePoints` | [FForcePoints](ForcePoints.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
