# UMIAGA_SeekerBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared ga seeker behavior and data; extends ga character base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_SeekerBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_SeekerBase : public UMIAGA_CharacterBase, public IMIASeekerAbilityInterface
```

## Inheritance and interfaces

- [UMIAGA_CharacterBase](MIAGA_CharacterBase.md)
- [IMIASeekerAbilityInterface](MIASeekerAbilityInterface.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [IsValidTarget](#fn-isvalidtarget) | pure |

<a id="fn-isvalidtarget"></a>
### IsValidTarget


<!-- auto-summary:methods:IsValidTarget -->

> **Summary.** Reports whether valid target is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsValidTarget(AActor* Target) const;
```

**Target:** a live `UMIAGA_SeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Target` | Input | `AActor*` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### RefSeeker


<!-- auto-summary:fields:RefSeeker -->

> **Summary.** Reference to the ref seeker object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
AMIASeekerBase* RefSeeker;
```

Connected types: [AMIASeekerBase](MIASeekerBase.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGA_PlayerBase](MIAGA_PlayerBase.md) | inherits | parent / interface |
