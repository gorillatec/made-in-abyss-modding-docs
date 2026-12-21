# UMIAHoldingItem_DeviceInterface

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Interface · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines holding item device interface gameplay or editor data and behavior; extends interface.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAHoldingItem_DeviceInterface">Open this type in the interactive class reference</a>

```cpp
class UMIAHoldingItem_DeviceInterface : public UInterface
class IMIAHoldingItem_DeviceInterface : public IInterface
```

## Inheritance and interfaces

- `UInterface` (engine/external)
- `IInterface` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SwitchOn](#fn-switchon) | overridable native event; callable |
| [SwitchOff](#fn-switchoff) | overridable native event; callable |
| [OnPut](#fn-onput) | overridable native event; callable |
| [IsSwitchOn](#fn-isswitchon) | overridable native event; pure (UE4 const/output rule) |
| [IsExpired](#fn-isexpired) | overridable native event; pure (UE4 const/output rule) |
| [CanUse](#fn-canuse) | overridable native event; pure (UE4 const/output rule) |

<a id="fn-switchon"></a>
### SwitchOn


<!-- auto-summary:methods:SwitchOn -->

> **Summary.** Performs switch on using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void SwitchOn();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-switchoff"></a>
### SwitchOff


<!-- auto-summary:methods:SwitchOff -->

> **Summary.** Performs switch off using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void SwitchOff();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onput"></a>
### OnPut


<!-- auto-summary:methods:OnPut -->

> **Summary.** Handles the put event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnPut();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isswitchon"></a>
### IsSwitchOn


<!-- auto-summary:methods:IsSwitchOn -->

> **Summary.** Reports whether switch on is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool IsSwitchOn() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isexpired"></a>
### IsExpired


<!-- auto-summary:methods:IsExpired -->

> **Summary.** Reports whether expired is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool IsExpired() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canuse"></a>
### CanUse


<!-- auto-summary:methods:CanUse -->

> **Summary.** Checks whether use is allowed.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool CanUse() const;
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
| [AMIAHoldingItem_DeviceBase](MIAHoldingItem_DeviceBase.md) | inherits | parent / interface |
| [AMIAHoldingItem_GrenadeWeaponBase](MIAHoldingItem_GrenadeWeaponBase.md) | inherits | parent / interface |
