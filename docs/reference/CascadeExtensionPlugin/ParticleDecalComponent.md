# UParticleDecalComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · CascadeExtensionPlugin** · Source header

<!-- auto-summary:class -->

> **Summary.** Decal component with particle-specific appearance and lifetime data.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FCascadeExtensionPlugin.ParticleDecalComponent">Open this type in the interactive class reference</a>

```cpp
class UParticleDecalComponent : public UDecalComponent
```

## Inheritance and interfaces

- `UDecalComponent` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### ModuleID


<!-- auto-summary:fields:ModuleID -->

> **Summary.** Identifier of the particle module that owns this decal.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ModuleID;
```

### TimeLeftUntilDestruction


<!-- auto-summary:fields:TimeLeftUntilDestruction -->

> **Summary.** Remaining lifetime before this component is destroyed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float TimeLeftUntilDestruction;
```

### BaseScale


<!-- auto-summary:fields:BaseScale -->

> **Summary.** Base size multiplier for the decal.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector BaseScale;
```
