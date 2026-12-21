# EMIARopeAttachType

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines emia rope attach type choices such as belay, left hand, type max.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EMIARopeAttachType">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EMIARopeAttachType : uint8 {
    Belay,
    LeftHand,
    TypeMax,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIARopeComponent](MIARopeComponent.md) | Input | [GetAttachComponentLocation / Type](MIARopeComponent.md#fn-getattachcomponentlocation) |
| [UMIARopeComponent](MIARopeComponent.md) | Input | [GetTetherIndex / Type](MIARopeComponent.md#fn-gettetherindex) |
| [UMIARopeComponent](MIARopeComponent.md) | Input | [GetTetherLocation / Type](MIARopeComponent.md#fn-gettetherlocation) |
