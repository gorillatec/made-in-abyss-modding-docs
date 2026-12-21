# FMIAGeneratorSetting

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups generator setting fields including amplitude, b out of sync into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGeneratorSetting">Open this type in the interactive class reference</a>

```cpp
struct FMIAGeneratorSetting
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Type


<!-- auto-summary:fields:Type -->

> **Summary.** Category or mode used for type.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EPulseType Type;
```

Connected types: [EPulseType](EPulseType.md).

### CycleMin


<!-- auto-summary:fields:CycleMin -->

> **Summary.** Numeric value for cycle min.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CycleMin;
```

### CycleMax


<!-- auto-summary:fields:CycleMax -->

> **Summary.** Numeric value for cycle max.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CycleMax;
```

### bOutOfSync


<!-- auto-summary:fields:bOutOfSync -->

> **Summary.** Boolean flag for out of sync.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bOutOfSync;
```

### Duty


<!-- auto-summary:fields:Duty -->

> **Summary.** Numeric value for duty.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Duty;
```

### ScaleMin


<!-- auto-summary:fields:ScaleMin -->

> **Summary.** Numeric value for scale min.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ScaleMin;
```

### ScaleMax


<!-- auto-summary:fields:ScaleMax -->

> **Summary.** Numeric value for scale max.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ScaleMax;
```

### Offset


<!-- auto-summary:fields:Offset -->

> **Summary.** Spatial value for offset.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Offset;
```

### Amplitude


<!-- auto-summary:fields:Amplitude -->

> **Summary.** Numeric value for amplitude.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Amplitude;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAPulseGeneratorComponent](MIAPulseGeneratorComponent.md) | property | `Generators` |
