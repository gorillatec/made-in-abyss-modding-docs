# FMIASeekerEvadeInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups seeker evade information fields including air, land into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASeekerEvadeInfo">Open this type in the interactive class reference</a>

```cpp
struct FMIASeekerEvadeInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Land


<!-- auto-summary:fields:Land -->

> **Summary.** Stored land value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerEvadeIndividualInfo Land;
```

Connected types: [FMIASeekerEvadeIndividualInfo](MIASeekerEvadeIndividualInfo.md).

### Air


<!-- auto-summary:fields:Air -->

> **Summary.** Stored air value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerEvadeIndividualInfo Air;
```

Connected types: [FMIASeekerEvadeIndividualInfo](MIASeekerEvadeIndividualInfo.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIASeekerEvadeInfoSet](MIASeekerEvadeInfoSet.md) | property | `Infos` |
