# FSaveHeader

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured save header data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.SaveHeader">Open this type in the interactive class reference</a>

```cpp
struct FSaveHeader
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### State


<!-- auto-summary:fields:State -->

> **Summary.** Numeric value for state.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 State;
```

### SlotNo


<!-- auto-summary:fields:SlotNo -->

> **Summary.** Numeric value for slot no.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 SlotNo;
```

### DateTime


<!-- auto-summary:fields:DateTime -->

> **Summary.** Timing value for date time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FDateTime DateTime;
```

### bIsHelloMode


<!-- auto-summary:fields:bIsHelloMode -->

> **Summary.** Indicates whether the object is marked hello mode.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsHelloMode;
```

### PlayerLevel


<!-- auto-summary:fields:PlayerLevel -->

> **Summary.** Numeric value for player level.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 PlayerLevel;
```

### PlayerWhistle


<!-- auto-summary:fields:PlayerWhistle -->

> **Summary.** Numeric value for player whistle.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 PlayerWhistle;
```

### PlayerName


<!-- auto-summary:fields:PlayerName -->

> **Summary.** Text used for player name.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FString PlayerName;
```

### PlayLocation


<!-- auto-summary:fields:PlayLocation -->

> **Summary.** Spatial value for play location.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 PlayLocation;
```

### EventNo


<!-- auto-summary:fields:EventNo -->

> **Summary.** Numeric value for event no.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 EventNo;
```

### PlayTime


<!-- auto-summary:fields:PlayTime -->

> **Summary.** Timing value for play time.

```cpp
UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
double PlayTime;
```

### PlayCount


<!-- auto-summary:fields:PlayCount -->

> **Summary.** Number of play.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 PlayCount;
```

### EventProgress


<!-- auto-summary:fields:EventProgress -->

> **Summary.** Numeric value for event progress.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 EventProgress;
```

### TutorialFlags


<!-- auto-summary:fields:TutorialFlags -->

> **Summary.** Collection of tutorial flags values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> TutorialFlags;
```

### DateTimeString


<!-- auto-summary:fields:DateTimeString -->

> **Summary.** Text used for date time string.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
FString DateTimeString;
```

### LocationText


<!-- auto-summary:fields:LocationText -->

> **Summary.** Text used for location text.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
FText LocationText;
```

### PlayTimeString


<!-- auto-summary:fields:PlayTimeString -->

> **Summary.** Text used for play time string.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
FString PlayTimeString;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGameInstance](MIAGameInstance.md) | property | `SlotInfos` |
| [UMIASaveGame](MIASaveGame.md) | property | `SaveHeader` |
