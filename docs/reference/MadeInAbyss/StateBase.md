# UStateBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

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
