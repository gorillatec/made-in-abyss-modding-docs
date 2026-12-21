# AMIAHoldingItem_GrenadeWeaponBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared holding item grenade weapon behavior and data.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAHoldingItem_GrenadeWeaponBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAHoldingItem_GrenadeWeaponBase : public AMIAHoldingItem_RangedWeaponBase, public IMIAHoldingItem_DeviceInterface
```

## Inheritance and interfaces

- [AMIAHoldingItem_RangedWeaponBase](MIAHoldingItem_RangedWeaponBase.md)
- [IMIAHoldingItem_DeviceInterface](MIAHoldingItem_DeviceInterface.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### TimedDeviceComponent


<!-- auto-summary:fields:TimedDeviceComponent -->

> **Summary.** Reference to the timed device component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIATimedDeviceComponent* TimedDeviceComponent;
```

Connected types: [UMIATimedDeviceComponent](MIATimedDeviceComponent.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAHoldingItem_AppleBase](MIAHoldingItem_AppleBase.md) | inherits | parent / interface |
| [AMIAHoldingItem_SmokeCandleTorchBase](MIAHoldingItem_SmokeCandleTorchBase.md) | inherits | parent / interface |
| [UMIAGA_Player_ThrowingItemBase](MIAGA_Player_ThrowingItemBase.md) | property | `RefWeapon` |
