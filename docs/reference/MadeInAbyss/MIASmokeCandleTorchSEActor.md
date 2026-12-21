# AMIASmokeCandleTorchSEActor

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines smoke candle torch se actor gameplay or editor data and behavior; extends actor.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASmokeCandleTorchSEActor">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIASmokeCandleTorchSEActor : public AActor
```

## Inheritance and interfaces

- `AActor` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### RefAudioComp


<!-- auto-summary:fields:RefAudioComp -->

> **Summary.** Reference to the ref audio comp object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UAudioComponent* RefAudioComp;
```

### PlaySEId


<!-- auto-summary:fields:PlaySEId -->

> **Summary.** Identifier for play se.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 PlaySEId;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIATimedDeviceComponent](MIATimedDeviceComponent.md) | property | `SEActorClass` |
| [UMIATimedDeviceComponent](MIATimedDeviceComponent.md) | property | `SpawnedSEActor` |
