# FMIACharacterAttribute

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIACharacterAttribute">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIACharacterAttribute
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Name

Header line 16 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FString Name;
```

### NameLanguage

Header line 19 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 NameLanguage;
```

### Appearance

Header line 22 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterAppearance Appearance;
```

Connected types: [FMIACharacterAppearance](MIACharacterAppearance.md).

### VoiceBank

Header line 25 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 VoiceBank;
```

### Whistle

Header line 28 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EWhistleRank Whistle;
```

Connected types: [EWhistleRank](EWhistleRank.md).

### ExplorerManager

Header line 31 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAExplorerManager ExplorerManager;
```

Connected types: [FMIAExplorerManager](MIAExplorerManager.md).

### RisingLoadResistances

Header line 34 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
TArray<FMIARisingLoadResistance> RisingLoadResistances;
```

Connected types: [FMIARisingLoadResistance](MIARisingLoadResistance.md).

### EquipCostume

Header line 37 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAEquipCostume EquipCostume;
```

Connected types: [FMIAEquipCostume](MIAEquipCostume.md).

### EquipItem

Header line 40 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAEquipItem EquipItem;
```

Connected types: [FMIAEquipItem](MIAEquipItem.md).

### SkillManager

Header line 43 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASkillManager SkillManager;
```

Connected types: [FMIASkillManager](MIASkillManager.md).

### bSecondWhistle

Header line 46 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bSecondWhistle;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIACharacterStatus](MIACharacterStatus.md) | Input | [Initialize / InAttribute](MIACharacterStatus.md#fn-initialize) |
| [UMIACharacterStatus](MIACharacterStatus.md) | Input | [UpdateOrthParamater / InAttribute](MIACharacterStatus.md#fn-updateorthparamater) |
| [UMIACharacterStatus](MIACharacterStatus.md) | property | `Attribute` |
| [UMIAGameInstance](MIAGameInstance.md) | property | `PlayerAttribute` |
| [UMIASeekerInterface](MIASeekerInterface.md) | returns | [GetCharacterAttribute](MIASeekerInterface.md#fn-getcharacterattribute) |
| [UMIAStatusFunctionLibrary](MIAStatusFunctionLibrary.md) | Input | [GetEquipCostumeFromAttribute / InAttribute](MIAStatusFunctionLibrary.md#fn-getequipcostumefromattribute) |
