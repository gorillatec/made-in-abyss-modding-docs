# FMIAMappingLinkInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups mapping link information fields including map id0, map id1 into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAMappingLinkInfo">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIAMappingLinkInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### MapId0


<!-- auto-summary:fields:MapId0 -->

> **Summary.** Numeric value for map id0.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 MapId0;
```

### MapId1


<!-- auto-summary:fields:MapId1 -->

> **Summary.** Numeric value for map id1.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 MapId1;
```

### MapPoint


<!-- auto-summary:fields:MapPoint -->

> **Summary.** Numeric value for map point.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 MapPoint;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAFlagManagerSubsystem](MIAFlagManagerSubsystem.md) | property | `MappingLinkInfos` |
