# UMIAAN_PhysParticleFxBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared an phys particle fx behavior and data; extends anim notify.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAAN_PhysParticleFxBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAAN_PhysParticleFxBase : public UAnimNotify
```

## Inheritance and interfaces

- `UAnimNotify` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### TypeEffects


<!-- auto-summary:fields:TypeEffects -->

> **Summary.** Collection of type effects values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<UParticleSystem*> TypeEffects;
```

### SocketAndOffsets


<!-- auto-summary:fields:SocketAndOffsets -->

> **Summary.** Collection of socket and offsets values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIASocketAndOffset> SocketAndOffsets;
```

Connected types: [FMIASocketAndOffset](MIASocketAndOffset.md).
