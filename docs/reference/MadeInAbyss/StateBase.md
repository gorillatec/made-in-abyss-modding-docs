# UStateBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared state behavior and data.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.StateBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UStateBase : public UObject, public IStateInterface
```

## Inheritance and interfaces

- `UObject` (engine/external)
- [IStateInterface](StateInterface.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UStateQueueComponentBase](StateQueueComponentBase.md) | Input | [PushState / State](StateQueueComponentBase.md#fn-pushstate) |
| [UStateQueueComponentBase](StateQueueComponentBase.md) | property | `CurrentState` |
| [UStateQueueComponentBase](StateQueueComponentBase.md) | returns | [PopState](StateQueueComponentBase.md#fn-popstate) |
| [UStateQueueManagerComponentBase](StateQueueManagerComponentBase.md) | Input | [PushState / State](StateQueueManagerComponentBase.md#fn-pushstate) |
