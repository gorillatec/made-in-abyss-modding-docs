# UMIAGA_Player_UseItemWithReuseTimeBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

```cpp
class MADEINABYSS_API UMIAGA_Player_UseItemWithReuseTimeBase : public UMIAGA_Player_UseItemBase
```

## Inheritance and interfaces

- [UMIAGA_Player_UseItemBase](MIAGA_Player_UseItemBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### ReuseTime

Header line 12 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ReuseTime;
```

### RefHoldingItem

Header line 15 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAHoldingItemBase* RefHoldingItem;
```

Connected types: [AMIAHoldingItemBase](MIAHoldingItemBase.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGA_Player_UseGasBall](MIAGA_Player_UseGasBall.md) | inherits | parent / interface |
| [UMIAGA_Player_UseHealingGoodsBase](MIAGA_Player_UseHealingGoodsBase.md) | inherits | parent / interface |
