# FMIACharacterAttribute

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups character attribute fields including appearance, b second whistle into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIACharacterAttribute">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIACharacterAttribute
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Name


<!-- auto-summary:fields:Name -->

> **Summary.** Text used for name.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FString Name;
```

### NameLanguage


<!-- auto-summary:fields:NameLanguage -->

> **Summary.** Numeric value for name language.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 NameLanguage;
```

### Appearance


<!-- auto-summary:fields:Appearance -->

> **Summary.** Stored appearance value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterAppearance Appearance;
```

Connected types: [FMIACharacterAppearance](MIACharacterAppearance.md).

### VoiceBank


<!-- auto-summary:fields:VoiceBank -->

> **Summary.** Numeric value for voice bank.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 VoiceBank;
```

### Whistle


<!-- auto-summary:fields:Whistle -->

> **Summary.** Category or mode used for whistle.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EWhistleRank Whistle;
```

Connected types: [EWhistleRank](EWhistleRank.md).

### ExplorerManager


<!-- auto-summary:fields:ExplorerManager -->

> **Summary.** Stored explorer manager value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAExplorerManager ExplorerManager;
```

Connected types: [FMIAExplorerManager](MIAExplorerManager.md).

### RisingLoadResistances


<!-- auto-summary:fields:RisingLoadResistances -->

> **Summary.** Collection of rising load resistances values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
TArray<FMIARisingLoadResistance> RisingLoadResistances;
```

Connected types: [FMIARisingLoadResistance](MIARisingLoadResistance.md).

### EquipCostume


<!-- auto-summary:fields:EquipCostume -->

> **Summary.** Stored equip costume value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAEquipCostume EquipCostume;
```

Connected types: [FMIAEquipCostume](MIAEquipCostume.md).

### EquipItem


<!-- auto-summary:fields:EquipItem -->

> **Summary.** Stored equip item value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAEquipItem EquipItem;
```

Connected types: [FMIAEquipItem](MIAEquipItem.md).

### SkillManager


<!-- auto-summary:fields:SkillManager -->

> **Summary.** Stored skill manager value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASkillManager SkillManager;
```

Connected types: [FMIASkillManager](MIASkillManager.md).

### bSecondWhistle


<!-- auto-summary:fields:bSecondWhistle -->

> **Summary.** Boolean flag for second whistle.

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
