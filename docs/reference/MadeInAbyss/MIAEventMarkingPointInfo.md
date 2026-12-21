# FMIAEventMarkingPointInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured event marking point info data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAEventMarkingPointInfo">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIAEventMarkingPointInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### EventType


<!-- auto-summary:fields:EventType -->

> **Summary.** Category or mode used for event type.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMappingEventType EventType;
```

Connected types: [EMappingEventType](EMappingEventType.md).

### EventId


<!-- auto-summary:fields:EventId -->

> **Summary.** Identifier for event.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 EventId;
```

### SubIndex


<!-- auto-summary:fields:SubIndex -->

> **Summary.** Position of sub in its collection.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 SubIndex;
```

### QuestId


<!-- auto-summary:fields:QuestId -->

> **Summary.** Identifier for quest.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 QuestId;
```

### MapId


<!-- auto-summary:fields:MapId -->

> **Summary.** Identifier for map.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 MapId;
```

### Location


<!-- auto-summary:fields:Location -->

> **Summary.** Spatial value for location.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector Location;
```

### bShowLocation


<!-- auto-summary:fields:bShowLocation -->

> **Summary.** Boolean flag for show location.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bShowLocation;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAFlagManagerSubsystem](MIAFlagManagerSubsystem.md) | property | `EventMarkingInfos` |
