# UMIAPlayerAbyssCursingDurationTimeInfoSet

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for player abyss cursing duration time.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAPlayerAbyssCursingDurationTimeInfoSet">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAPlayerAbyssCursingDurationTimeInfoSet : public UDataAsset
```

## Inheritance and interfaces

- `UDataAsset` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### RedWhistleDurationTimes


<!-- auto-summary:fields:RedWhistleDurationTimes -->

> **Summary.** Collection of red whistle duration times values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<float> RedWhistleDurationTimes;
```

### BlueWhistleDurationTimes


<!-- auto-summary:fields:BlueWhistleDurationTimes -->

> **Summary.** Collection of blue whistle duration times values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<float> BlueWhistleDurationTimes;
```

### MoonWhistleDurationTimes


<!-- auto-summary:fields:MoonWhistleDurationTimes -->

> **Summary.** Collection of moon whistle duration times values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<float> MoonWhistleDurationTimes;
```

### BlackWhistleDurationTimes


<!-- auto-summary:fields:BlackWhistleDurationTimes -->

> **Summary.** Collection of black whistle duration times values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<float> BlackWhistleDurationTimes;
```

### WhiteWhistleDurationTimes


<!-- auto-summary:fields:WhiteWhistleDurationTimes -->

> **Summary.** Collection of white whistle duration times values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<float> WhiteWhistleDurationTimes;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerBase](MIAPlayerBase.md) | property | `AbyssCursingDurationTimeInfoSet` |
