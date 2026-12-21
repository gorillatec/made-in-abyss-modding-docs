# UMIASeekerDyingAndDeathInfoSet

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASeekerDyingAndDeathInfoSet">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIASeekerDyingAndDeathInfoSet : public UDataAsset
```

## Inheritance and interfaces

- `UDataAsset` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Infos

Header line 13 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<FGameplayTag, FMIASeekerDyingAndDeathInfo> Infos;
```

Connected types: [FMIASeekerDyingAndDeathInfo](MIASeekerDyingAndDeathInfo.md).

### SimilarInfos

Header line 16 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<FGameplayTag, FMIASeekerSimilarInfo> SimilarInfos;
```

Connected types: [FMIASeekerSimilarInfo](MIASeekerSimilarInfo.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIASeekerBase](MIASeekerBase.md) | property | `DyingAndDeathInfoSet` |
| [UMIACompositeSettingInfoSet](MIACompositeSettingInfoSet.md) | property | `DyingAndDeathInfoSet` |
