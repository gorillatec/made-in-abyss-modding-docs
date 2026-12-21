# AMIAEnemyAIController

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Controls enemy artificial intelligence input or AI behavior; extends artificial intelligence controller base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAEnemyAIController">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAEnemyAIController : public AMIAAIControllerBase
```

## Inheritance and interfaces

- [AMIAAIControllerBase](MIAAIControllerBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetTerritoryLocation](#fn-setterritorylocation) | callable |
| [PlayerIsInsideTerritory](#fn-playerisinsideterritory) | pure |
| [NearCheckFromVector](#fn-nearcheckfromvector) | callable |
| [IsTerritoryInside](#fn-isterritoryinside) | pure |
| [GetTerritoryRadius](#fn-getterritoryradius) | pure |
| [GetTerritoryLocation](#fn-getterritorylocation) | pure |
| [GetTerritoryHeight](#fn-getterritoryheight) | pure |

<a id="fn-setterritorylocation"></a>
### SetTerritoryLocation


<!-- auto-summary:methods:SetTerritoryLocation -->

> **Summary.** Sets or updates territory location.

```cpp
UFUNCTION(BlueprintCallable)
void SetTerritoryLocation(const FVector Location);
```

**Target:** a live `AMIAEnemyAIController` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Location` | Input | `const FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playerisinsideterritory"></a>
### PlayerIsInsideTerritory


<!-- auto-summary:methods:PlayerIsInsideTerritory -->

> **Summary.** Starts is inside territory.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool PlayerIsInsideTerritory() const;
```

**Target:** a live `AMIAEnemyAIController` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-nearcheckfromvector"></a>
### NearCheckFromVector


<!-- auto-summary:methods:NearCheckFromVector -->

> **Summary.** Handles near check from vector.

```cpp
UFUNCTION(BlueprintCallable)
bool NearCheckFromVector(float Length, bool bPlayerOnly, const TArray<FVector> Vectors);
```

**Target:** a live `AMIAEnemyAIController` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Length` | Input | `float` | — |
| `bPlayerOnly` | Input | `bool` | — |
| `Vectors` | Input | `const TArray<FVector>` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isterritoryinside"></a>
### IsTerritoryInside


<!-- auto-summary:methods:IsTerritoryInside -->

> **Summary.** Checks whether a target is inside the enemy’s territory bounds.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsTerritoryInside(const FVector Target, float Offset) const;
```

**Target:** a live `AMIAEnemyAIController` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Target` | Input | `const FVector` | — |
| `Offset` | Input | `float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getterritoryradius"></a>
### GetTerritoryRadius


<!-- auto-summary:methods:GetTerritoryRadius -->

> **Summary.** Returns territory radius.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetTerritoryRadius() const;
```

**Target:** a live `AMIAEnemyAIController` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getterritorylocation"></a>
### GetTerritoryLocation


<!-- auto-summary:methods:GetTerritoryLocation -->

> **Summary.** Returns territory center.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FVector GetTerritoryLocation() const;
```

**Target:** a live `AMIAEnemyAIController` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getterritoryheight"></a>
### GetTerritoryHeight


<!-- auto-summary:methods:GetTerritoryHeight -->

> **Summary.** Returns territory height data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetTerritoryHeight() const;
```

**Target:** a live `AMIAEnemyAIController` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAEnemyBase](MIAEnemyBase.md) | property | `EnemyController` |
