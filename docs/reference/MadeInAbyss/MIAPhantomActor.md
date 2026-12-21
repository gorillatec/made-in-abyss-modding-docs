# AMIAPhantomActor

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines phantom actor gameplay or editor data and behavior; extends character base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAPhantomActor">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAPhantomActor : public AMIACharacterBase
```

## Inheritance and interfaces

- [AMIACharacterBase](MIACharacterBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### UCelCharaComponent


<!-- auto-summary:fields:UCelCharaComponent -->

> **Summary.** Reference to the u cel chara component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UUCelCharaComponent* UCelCharaComponent;
```

Connected types: [UUCelCharaComponent](UCelCharaComponent.md).

### ModularCharacterComponent


<!-- auto-summary:fields:ModularCharacterComponent -->

> **Summary.** Reference to the modular character component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAModularCharacterComponent* ModularCharacterComponent;
```

Connected types: [UMIAModularCharacterComponent](MIAModularCharacterComponent.md).

### FacialManagerComponent


<!-- auto-summary:fields:FacialManagerComponent -->

> **Summary.** Reference to the facial manager component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAFacialManagerComponent* FacialManagerComponent;
```

Connected types: [UMIAFacialManagerComponent](MIAFacialManagerComponent.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPhantomManager](MIAPhantomManager.md) | Input | [AddSpawnedPhantom / Actor](MIAPhantomManager.md#fn-addspawnedphantom) |
| [AMIAPhantomManager](MIAPhantomManager.md) | Input | [OnSpawnPhantom / Asset](MIAPhantomManager.md#fn-onspawnphantom) |
| [AMIAPhantomManager](MIAPhantomManager.md) | property | `SpawnedList` |
| [FPhantomMembers](PhantomMembers.md) | property | `Members` |
