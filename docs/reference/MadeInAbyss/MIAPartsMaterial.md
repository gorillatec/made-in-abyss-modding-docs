# FMIAPartsMaterial

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups parts material fields including base color, base texture into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAPartsMaterial">Open this type in the interactive class reference</a>

```cpp
struct FMIAPartsMaterial
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### TargetType


<!-- auto-summary:fields:TargetType -->

> **Summary.** Category or mode used for target type.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMIAPartsMaterialTargetType TargetType;
```

Connected types: [EMIAPartsMaterialTargetType](EMIAPartsMaterialTargetType.md).

### RefManager


<!-- auto-summary:fields:RefManager -->

> **Summary.** Reference to the ref manager object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TWeakObjectPtr<UMIAPartsMeshManager> RefManager;
```

Connected types: [UMIAPartsMeshManager](MIAPartsMeshManager.md).

### BloodTexture


<!-- auto-summary:fields:BloodTexture -->

> **Summary.** Reference to the blood texture object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSoftObjectPtr<UTexture2D> BloodTexture;
```

### BaseTexture


<!-- auto-summary:fields:BaseTexture -->

> **Summary.** Reference to the base texture object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSoftObjectPtr<UTexture2D> BaseTexture;
```

### IntensityTexture


<!-- auto-summary:fields:IntensityTexture -->

> **Summary.** Reference to the intensity texture object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSoftObjectPtr<UTexture2D> IntensityTexture;
```

### NormalTexture


<!-- auto-summary:fields:NormalTexture -->

> **Summary.** Reference to the normal texture object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSoftObjectPtr<UTexture2D> NormalTexture;
```

### BaseColor


<!-- auto-summary:fields:BaseColor -->

> **Summary.** Stored base color value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FLinearColor BaseColor;
```

### ShadowColor


<!-- auto-summary:fields:ShadowColor -->

> **Summary.** Stored shadow color value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FLinearColor ShadowColor;
```

### RimLightColor


<!-- auto-summary:fields:RimLightColor -->

> **Summary.** Stored rim light color value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FLinearColor RimLightColor;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAPartsMeshManager](MIAPartsMeshManager.md) | property | `PartsMaterials` |
