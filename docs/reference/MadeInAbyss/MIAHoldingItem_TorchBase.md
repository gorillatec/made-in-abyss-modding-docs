# AMIAHoldingItem_TorchBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared holding item torch behavior and data.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAHoldingItem_TorchBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAHoldingItem_TorchBase : public AMIAHoldingItem_SmokeCandleTorchBase
```

## Inheritance and interfaces

- [AMIAHoldingItem_SmokeCandleTorchBase](MIAHoldingItem_SmokeCandleTorchBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### RefPointLightComp


<!-- auto-summary:fields:RefPointLightComp -->

> **Summary.** Reference to the ref point light comp object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
UPointLightComponent* RefPointLightComp;
```

### RefEnvLightActors


<!-- auto-summary:fields:RefEnvLightActors -->

> **Summary.** Collection of ref env light actors values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
TArray<AUCelEnvLightActor*> RefEnvLightActors;
```

Connected types: [AUCelEnvLightActor](UCelEnvLightActor.md).
