# FMIASupporterVoiceInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured supporter voice info data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASupporterVoiceInfo">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIASupporterVoiceInfo : public FTableRowBase
```

## Inheritance and interfaces

- `FTableRowBase` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Kind


<!-- auto-summary:fields:Kind -->

> **Summary.** Category or mode used for kind.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
ESupporterVoiceKind Kind;
```

Connected types: [ESupporterVoiceKind](ESupporterVoiceKind.md).

### CharaID


<!-- auto-summary:fields:CharaID -->

> **Summary.** Identifier for chara.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 CharaID;
```

### bIsHelloMode


<!-- auto-summary:fields:bIsHelloMode -->

> **Summary.** Indicates whether the object is marked hello mode.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsHelloMode;
```

### bPcStateVoice


<!-- auto-summary:fields:bPcStateVoice -->

> **Summary.** Boolean flag for pc state voice.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bPcStateVoice;
```

### bIsRepeat


<!-- auto-summary:fields:bIsRepeat -->

> **Summary.** Indicates whether the object is marked repeat.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsRepeat;
```

### bManyTimes


<!-- auto-summary:fields:bManyTimes -->

> **Summary.** Boolean flag for many times.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bManyTimes;
```

### Rate


<!-- auto-summary:fields:Rate -->

> **Summary.** Rate or multiplier for rate.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 Rate;
```

### VoiceNo


<!-- auto-summary:fields:VoiceNo -->

> **Summary.** Numeric value for voice no.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 VoiceNo;
```

### LinkVoiceNo


<!-- auto-summary:fields:LinkVoiceNo -->

> **Summary.** Numeric value for link voice no.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 LinkVoiceNo;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIASupporterVoiceInfos](MIASupporterVoiceInfos.md) | property | `VoiceInfo` |
