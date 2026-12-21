# UEventPartsWidgetInterface

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Interface · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines event parts widget interface gameplay or editor data and behavior; extends interface.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EventPartsWidgetInterface">Open this type in the interactive class reference</a>

```cpp
class UEventPartsWidgetInterface : public UInterface
class IEventPartsWidgetInterface : public IInterface
```

## Inheritance and interfaces

- `UInterface` (engine/external)
- `IInterface` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetShopKind](#fn-setshopkind) | overridable native event; callable |
| [SetMakingInfo](#fn-setmakinginfo) | overridable native event; callable |
| [SetActionType](#fn-setactiontype) | overridable native event; callable |
| [IsFacilityBought](#fn-isfacilitybought) | overridable native event; pure (UE4 const/output rule) |

<a id="fn-setshopkind"></a>
### SetShopKind


<!-- auto-summary:methods:SetShopKind -->

> **Summary.** Sets or updates shop kind.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool SetShopKind(const uint8 InKind);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InKind` | Input | `const uint8` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setmakinginfo"></a>
### SetMakingInfo


<!-- auto-summary:methods:SetMakingInfo -->

> **Summary.** Sets or updates making information.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool SetMakingInfo(const bool bInitialize, const bool bCancel, const bool bOrbiting, const bool bEvent);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bInitialize` | Input | `const bool` | — |
| `bCancel` | Input | `const bool` | — |
| `bOrbiting` | Input | `const bool` | — |
| `bEvent` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setactiontype"></a>
### SetActionType


<!-- auto-summary:methods:SetActionType -->

> **Summary.** Sets or updates action type.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool SetActionType(const uint8 InType);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InType` | Input | `const uint8` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isfacilitybought"></a>
### IsFacilityBought


<!-- auto-summary:methods:IsFacilityBought -->

> **Summary.** Reports whether facility bought is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool IsFacilityBought() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
