# FMIAMotionSubtraction

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups motion subtraction fields including base value, b is triggered into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAMotionSubtraction">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIAMotionSubtraction : public FTableRowBase
```

## Inheritance and interfaces

- `FTableRowBase` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Motion


<!-- auto-summary:fields:Motion -->

> **Summary.** Category or mode used for motion.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
ESubtractionMotionKind Motion;
```

Connected types: [ESubtractionMotionKind](ESubtractionMotionKind.md).

### bIsTriggered


<!-- auto-summary:fields:bIsTriggered -->

> **Summary.** Indicates whether the object is marked triggered.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsTriggered;
```

### Value


<!-- auto-summary:fields:Value -->

> **Summary.** Numeric value for value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Value;
```

### WeightCoefficients


<!-- auto-summary:fields:WeightCoefficients -->

> **Summary.** Collection of weight coefficients values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
TArray<float> WeightCoefficients;
```

### BaseValue


<!-- auto-summary:fields:BaseValue -->

> **Summary.** Numeric value for base value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float BaseValue;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIACharaStatusSetting](MIACharaStatusSetting.md) | property | `SatietySubtractions` |
