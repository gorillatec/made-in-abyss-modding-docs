# FMIACameraParam

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups camera param fields including field of view, location into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIACameraParam">Open this type in the interactive class reference</a>

```cpp
struct FMIACameraParam
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Location


<!-- auto-summary:fields:Location -->

> **Summary.** Spatial value for location.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector Location;
```

### FOV


<!-- auto-summary:fields:FOV -->

> **Summary.** Numeric value for field of view.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float FOV;
```

### ViewPitchMin


<!-- auto-summary:fields:ViewPitchMin -->

> **Summary.** Numeric value for view pitch min.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ViewPitchMin;
```

### ViewPitchMax


<!-- auto-summary:fields:ViewPitchMax -->

> **Summary.** Numeric value for view pitch max.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ViewPitchMax;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIATPSCameraBase](MIATPSCameraBase.md) | property | `CameraParams` |
| [AMIATPSCameraBase](MIATPSCameraBase.md) | property | `FollowCameraParam` |
