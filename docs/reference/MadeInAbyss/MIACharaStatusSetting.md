# UMIACharaStatusSetting

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines chara status setting gameplay or editor data and behavior; extends data asset.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIACharaStatusSetting">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIACharaStatusSetting : public UDataAsset
```

## Inheritance and interfaces

- `UDataAsset` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SettingDump](#fn-settingdump) | callable |
| [Import](#fn-import) | callable |

<a id="fn-settingdump"></a>
### SettingDump


<!-- auto-summary:methods:SettingDump -->

> **Summary.** Sets or updates ting dump.

```cpp
UFUNCTION(BlueprintCallable)
void SettingDump();
```

**Target:** a live `UMIACharaStatusSetting` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-import"></a>
### Import


<!-- auto-summary:methods:Import -->

> **Summary.** Performs import using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void Import();
```

**Target:** a live `UMIACharaStatusSetting` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### RucksackWeights


<!-- auto-summary:fields:RucksackWeights -->

> **Summary.** Collection of rucksack weights values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
TArray<float> RucksackWeights;
```

### RucksackWeightExpInfos


<!-- auto-summary:fields:RucksackWeightExpInfos -->

> **Summary.** Collection of rucksack weight exp infos values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FRucksackWeightExpInfo> RucksackWeightExpInfos;
```

Connected types: [FRucksackWeightExpInfo](RucksackWeightExpInfo.md).

### SignOfRemainingRates


<!-- auto-summary:fields:SignOfRemainingRates -->

> **Summary.** Collection of sign of remaining rates values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<float> SignOfRemainingRates;
```

### SignOfMarginRate


<!-- auto-summary:fields:SignOfMarginRate -->

> **Summary.** Rate or multiplier for sign of margin rate.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SignOfMarginRate;
```

### RedWhistleTimes


<!-- auto-summary:fields:RedWhistleTimes -->

> **Summary.** Collection of red whistle times values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
TArray<float> RedWhistleTimes;
```

### BlueWhistleTimes


<!-- auto-summary:fields:BlueWhistleTimes -->

> **Summary.** Collection of blue whistle times values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
TArray<float> BlueWhistleTimes;
```

### MoonWhistleTimes


<!-- auto-summary:fields:MoonWhistleTimes -->

> **Summary.** Collection of moon whistle times values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
TArray<float> MoonWhistleTimes;
```

### BlackWhistleTimes


<!-- auto-summary:fields:BlackWhistleTimes -->

> **Summary.** Collection of black whistle times values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
TArray<float> BlackWhistleTimes;
```

### WhiteWhistleTimes


<!-- auto-summary:fields:WhiteWhistleTimes -->

> **Summary.** Collection of white whistle times values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
TArray<float> WhiteWhistleTimes;
```

### SatietyAttackInfo


<!-- auto-summary:fields:SatietyAttackInfo -->

> **Summary.** Collection of satiety attack information values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FGaugeChangeInfo> SatietyAttackInfo;
```

Connected types: [FGaugeChangeInfo](GaugeChangeInfo.md).

### SatietyFatigueThreshold


<!-- auto-summary:fields:SatietyFatigueThreshold -->

> **Summary.** Numeric value for satiety fatigue threshold.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SatietyFatigueThreshold;
```

### RisingLoadSettings


<!-- auto-summary:fields:RisingLoadSettings -->

> **Summary.** Collection of rising load settings values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIARisingLoadSetting> RisingLoadSettings;
```

Connected types: [FMIARisingLoadSetting](MIARisingLoadSetting.md).

### SatietySubtractions


<!-- auto-summary:fields:SatietySubtractions -->

> **Summary.** Collection of satiety subtractions values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAMotionSubtraction> SatietySubtractions;
```

Connected types: [FMIAMotionSubtraction](MIAMotionSubtraction.md).

### RecoveryStaminaInfos


<!-- auto-summary:fields:RecoveryStaminaInfos -->

> **Summary.** Collection of recovery stamina infos values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FRecoveryStaminaInfo> RecoveryStaminaInfos;
```

Connected types: [FRecoveryStaminaInfo](RecoveryStaminaInfo.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIACharacterStatus](MIACharacterStatus.md) | property | `StatusInfo` |
