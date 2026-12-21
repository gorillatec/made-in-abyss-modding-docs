# UMIAHakenHelperComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Adds haken helper behavior to its owning actor; extends gimmick helper component.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAHakenHelperComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAHakenHelperComponent : public UMIAGimmickHelperComponent
```

## Inheritance and interfaces

- [UMIAGimmickHelperComponent](MIAGimmickHelperComponent.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [CheckEnteredFoundation](#fn-checkenteredfoundation) | callable |

<a id="fn-checkenteredfoundation"></a>
### CheckEnteredFoundation


<!-- auto-summary:methods:CheckEnteredFoundation -->

> **Summary.** Checks entered foundation against current state.

```cpp
UFUNCTION(BlueprintCallable)
bool CheckEnteredFoundation(AActor* OtherActor, UPrimitiveComponent* OtherComp);
```

**Target:** a live `UMIAHakenHelperComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OtherActor` | Input | `AActor*` | — |
| `OtherComp` | Input | `UPrimitiveComponent*` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### HelpText_HakenSet


<!-- auto-summary:fields:HelpText_HakenSet -->

> **Summary.** Text used for help text haken set.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText HelpText_HakenSet;
```
