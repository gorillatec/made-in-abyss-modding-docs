# UMIASignificanceManagerComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Coordinates significance objects and lifecycle; extends actor component.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASignificanceManagerComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIASignificanceManagerComponent : public UActorComponent
```

## Inheritance and interfaces

- `UActorComponent` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [UpdateSignificance](#fn-updatesignificance) | callable |
| [UnregisterObject](#fn-unregisterobject) | callable |
| [RegisterObject](#fn-registerobject) | callable |

<a id="fn-updatesignificance"></a>
### UpdateSignificance


<!-- auto-summary:methods:UpdateSignificance -->

> **Summary.** Updates significance.

```cpp
UFUNCTION(BlueprintCallable)
void UpdateSignificance(const TArray<FTransform>& Viewpoints);
```

**Target:** a live `UMIASignificanceManagerComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Viewpoints` | Input | `const TArray<FTransform>&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-unregisterobject"></a>
### UnregisterObject


<!-- auto-summary:methods:UnregisterObject -->

> **Summary.** Performs unregister object using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void UnregisterObject(AActor* Actor);
```

**Target:** a live `UMIASignificanceManagerComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Actor` | Input | `AActor*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-registerobject"></a>
### RegisterObject


<!-- auto-summary:methods:RegisterObject -->

> **Summary.** Performs register object using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void RegisterObject(AActor* Actor);
```

**Target:** a live `UMIASignificanceManagerComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Actor` | Input | `AActor*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### SignificanceBucketSize


<!-- auto-summary:fields:SignificanceBucketSize -->

> **Summary.** Number or size of significance bucket size.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
TArray<int32> SignificanceBucketSize;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAGameModeBase](MIAGameModeBase.md) | property | `SignificanceManager` |
