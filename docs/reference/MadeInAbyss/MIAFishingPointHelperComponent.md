# UMIAFishingPointHelperComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Adds fishing point helper behavior to its owning actor; extends gimmick helper component.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAFishingPointHelperComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAFishingPointHelperComponent : public UMIAGimmickHelperComponent
```

## Inheritance and interfaces

- [UMIAGimmickHelperComponent](MIAGimmickHelperComponent.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [CheckEnteredCollision](#fn-checkenteredcollision) | callable |

<a id="fn-checkenteredcollision"></a>
### CheckEnteredCollision


<!-- auto-summary:methods:CheckEnteredCollision -->

> **Summary.** Checks entered collision against current state.

```cpp
UFUNCTION(BlueprintCallable)
bool CheckEnteredCollision(AActor* OtherActor, UPrimitiveComponent* OtherComp);
```

**Target:** a live `UMIAFishingPointHelperComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OtherActor` | Input | `AActor*` | — |
| `OtherComp` | Input | `UPrimitiveComponent*` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### HelpText_Fishing


<!-- auto-summary:fields:HelpText_Fishing -->

> **Summary.** Text used for help text fishing.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText HelpText_Fishing;
```

### bChangedHoldingItem


<!-- auto-summary:fields:bChangedHoldingItem -->

> **Summary.** Boolean flag for changed holding item.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bChangedHoldingItem;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAFishingPointInterface](MIAFishingPointInterface.md) | returns | [GetFishingPointHelperComponent](MIAFishingPointInterface.md#fn-getfishingpointhelpercomponent) |
