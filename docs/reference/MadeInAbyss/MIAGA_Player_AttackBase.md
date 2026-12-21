# UMIAGA_Player_AttackBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared ga player attack behavior and data; extends ga player base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_AttackBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_AttackBase : public UMIAGA_PlayerBase
```

## Inheritance and interfaces

- [UMIAGA_PlayerBase](MIAGA_PlayerBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [UpdateTarget](#fn-updatetarget) | callable |
| [GetTarget](#fn-gettarget) | pure |

<a id="fn-updatetarget"></a>
### UpdateTarget


<!-- auto-summary:methods:UpdateTarget -->

> **Summary.** Updates target from current game state.

```cpp
UFUNCTION(BlueprintCallable)
void UpdateTarget(float inTargetSearchRange, float inTargetPriorityRange, float inTargetFOV, bool inbLockon);
```

**Target:** a live `UMIAGA_Player_AttackBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `inTargetSearchRange` | Input | `float` | — |
| `inTargetPriorityRange` | Input | `float` | — |
| `inTargetFOV` | Input | `float` | — |
| `inbLockon` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-gettarget"></a>
### GetTarget


<!-- auto-summary:methods:GetTarget -->

> **Summary.** Returns target data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
AActor* GetTarget() const;
```

**Target:** a live `UMIAGA_Player_AttackBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `AActor*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGA_Player_ChargeAttack](MIAGA_Player_ChargeAttack.md) | inherits | parent / interface |
| [UMIAGA_Player_Combo](MIAGA_Player_Combo.md) | inherits | parent / interface |
