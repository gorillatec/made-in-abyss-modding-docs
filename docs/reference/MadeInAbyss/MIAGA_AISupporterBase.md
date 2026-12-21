# UMIAGA_AISupporterBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared ga artificial intelligence supporter behavior and data; extends ga character base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_AISupporterBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_AISupporterBase : public UMIAGA_CharacterBase
```

## Inheritance and interfaces

- [UMIAGA_CharacterBase](MIAGA_CharacterBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### RefSupporter


<!-- auto-summary:fields:RefSupporter -->

> **Summary.** Reference to the ref supporter object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
AMIAAISupporterBase* RefSupporter;
```

Connected types: [AMIAAISupporterBase](MIAAISupporterBase.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGA_RegRopeBase](MIAGA_RegRopeBase.md) | inherits | parent / interface |
| [UMIAGA_RegRope_ActionBase](MIAGA_RegRope_ActionBase.md) | inherits | parent / interface |
| [UMIAGA_RegRope_MoveToNavMesh](MIAGA_RegRope_MoveToNavMesh.md) | inherits | parent / interface |
