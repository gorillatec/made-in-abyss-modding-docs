# UMIACharaStatusSetting

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 61 · C++ access: `public` · callable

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

Header line 64 · C++ access: `public` · callable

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

Header line 15 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
TArray<float> RucksackWeights;
```

### RucksackWeightExpInfos

Header line 18 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FRucksackWeightExpInfo> RucksackWeightExpInfos;
```

Connected types: [FRucksackWeightExpInfo](RucksackWeightExpInfo.md).

### SignOfRemainingRates

Header line 21 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<float> SignOfRemainingRates;
```

### SignOfMarginRate

Header line 24 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SignOfMarginRate;
```

### RedWhistleTimes

Header line 27 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
TArray<float> RedWhistleTimes;
```

### BlueWhistleTimes

Header line 30 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
TArray<float> BlueWhistleTimes;
```

### MoonWhistleTimes

Header line 33 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
TArray<float> MoonWhistleTimes;
```

### BlackWhistleTimes

Header line 36 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
TArray<float> BlackWhistleTimes;
```

### WhiteWhistleTimes

Header line 39 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
TArray<float> WhiteWhistleTimes;
```

### SatietyAttackInfo

Header line 43 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FGaugeChangeInfo> SatietyAttackInfo;
```

Connected types: [FGaugeChangeInfo](GaugeChangeInfo.md).

### SatietyFatigueThreshold

Header line 46 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SatietyFatigueThreshold;
```

### RisingLoadSettings

Header line 49 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIARisingLoadSetting> RisingLoadSettings;
```

Connected types: [FMIARisingLoadSetting](MIARisingLoadSetting.md).

### SatietySubtractions

Header line 52 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAMotionSubtraction> SatietySubtractions;
```

Connected types: [FMIAMotionSubtraction](MIAMotionSubtraction.md).

### RecoveryStaminaInfos

Header line 55 · C++ `private` · read/write in Blueprint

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
