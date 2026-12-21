# UMIABackPackComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Adds back pack behavior to its owning actor; extends actor component.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIABackPackComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIABackPackComponent : public UActorComponent, public IMIABagInterface
```

## Inheritance and interfaces

- `UActorComponent` (engine/external)
- [IMIABagInterface](MIABagInterface.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### BackPack


<!-- auto-summary:fields:BackPack -->

> **Summary.** Stored back pack value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIABackPack BackPack;
```

Connected types: [FMIABackPack](MIABackPack.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerBase](MIAPlayerBase.md) | property | `BackpackComponent` |
| [AMIAPlayerBase](MIAPlayerBase.md) | returns | [GetBackPackComponent](MIAPlayerBase.md#fn-getbackpackcomponent) |
