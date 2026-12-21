# FMIAPostprocessMaterialInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured postprocess material info data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAPostprocessMaterialInfo">Open this type in the interactive class reference</a>

```cpp
struct FMIAPostprocessMaterialInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Tag


<!-- auto-summary:fields:Tag -->

> **Summary.** Gameplay tag for tag.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayTag Tag;
```

### Material


<!-- auto-summary:fields:Material -->

> **Summary.** Reference to the material object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMaterialInterface* Material;
```

### bUseMaterialInstanceDynamic


<!-- auto-summary:fields:bUseMaterialInstanceDynamic -->

> **Summary.** Controls whether material instance dynamic is used.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bUseMaterialInstanceDynamic;
```

### Setting


<!-- auto-summary:fields:Setting -->

> **Summary.** Stored setting value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FPostProcessSettings Setting;
```

### MaterialInstanceDynamic


<!-- auto-summary:fields:MaterialInstanceDynamic -->

> **Summary.** Reference to the material instance dynamic object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMaterialInstanceDynamic* MaterialInstanceDynamic;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIATPSCameraBase](MIATPSCameraBase.md) | property | `PostprocessMaterialInfos` |
