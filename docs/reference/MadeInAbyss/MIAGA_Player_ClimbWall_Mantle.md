# UMIAGA_Player_ClimbWall_Mantle

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for ga player climb wall mantle.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_ClimbWall_Mantle">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_ClimbWall_Mantle : public UMIAGA_PlayerBase
```

## Inheritance and interfaces

- [UMIAGA_PlayerBase](MIAGA_PlayerBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [RestoreBehavior](#fn-restorebehavior) | callable |
| [InitBehavior](#fn-initbehavior) | callable |

<a id="fn-restorebehavior"></a>
### RestoreBehavior


<!-- auto-summary:methods:RestoreBehavior -->

> **Summary.** Performs restore behavior using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void RestoreBehavior(bool bOnlyRestoreWeather);
```

**Target:** a live `UMIAGA_Player_ClimbWall_Mantle` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bOnlyRestoreWeather` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initbehavior"></a>
### InitBehavior


<!-- auto-summary:methods:InitBehavior -->

> **Summary.** Initializes behavior data.

```cpp
UFUNCTION(BlueprintCallable)
void InitBehavior();
```

**Target:** a live `UMIAGA_Player_ClimbWall_Mantle` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### RefClimbWallComponent


<!-- auto-summary:fields:RefClimbWallComponent -->

> **Summary.** Reference to the ref climb wall component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAClimbWallComponent* RefClimbWallComponent;
```

Connected types: [UMIAClimbWallComponent](MIAClimbWallComponent.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGA_Player_ClimbWall_MantleDown](MIAGA_Player_ClimbWall_MantleDown.md) | inherits | parent / interface |
| [UMIAGA_Player_ClimbWall_MantleUp](MIAGA_Player_ClimbWall_MantleUp.md) | inherits | parent / interface |
