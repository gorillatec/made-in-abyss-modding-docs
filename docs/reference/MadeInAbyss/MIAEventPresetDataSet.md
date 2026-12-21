# UMIAEventPresetDataSet

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines event preset data set gameplay or editor data and behavior; extends data asset.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAEventPresetDataSet">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAEventPresetDataSet : public UDataAsset
```

## Inheritance and interfaces

- `UDataAsset` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### PresetCamera


<!-- auto-summary:fields:PresetCamera -->

> **Summary.** Collection of preset camera values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAPresetCameraStruct> PresetCamera;
```

Connected types: [FMIAPresetCameraStruct](MIAPresetCameraStruct.md).

### CinemaCamera


<!-- auto-summary:fields:CinemaCamera -->

> **Summary.** Collection of cinema camera values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<TSubclassOf<ACameraActor>> CinemaCamera;
```
