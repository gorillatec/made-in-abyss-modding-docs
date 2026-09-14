# EMIARopeAttachType

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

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
