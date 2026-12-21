# AUCelEnvLightActor

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines u cel env light actor gameplay or editor data and behavior; extends actor.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.UCelEnvLightActor">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AUCelEnvLightActor : public AActor
```

## Inheritance and interfaces

- `AActor` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### EnvCol


<!-- auto-summary:fields:EnvCol -->

> **Summary.** Stored env col value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
FLinearColor EnvCol;
```

### Radius


<!-- auto-summary:fields:Radius -->

> **Summary.** Spatial limit or size for radius.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
float Radius;
```

### Intensity


<!-- auto-summary:fields:Intensity -->

> **Summary.** Numeric value for intensity.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
float Intensity;
```

### Visiblity


<!-- auto-summary:fields:Visiblity -->

> **Summary.** Boolean value for visiblity.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
bool Visiblity;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAHoldingItem_HeadLightBase](MIAHoldingItem_HeadLightBase.md) | property | `RefUCelEnvLightActor` |
| [AMIAHoldingItem_TorchBase](MIAHoldingItem_TorchBase.md) | property | `RefEnvLightActors` |
