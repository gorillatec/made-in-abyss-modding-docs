# UMIAWeatherState

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores and updates weather runtime state.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAWeatherState">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAWeatherState : public UObject
```

## Inheritance and interfaces

- `UObject` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OverrideWeather](#fn-overrideweather) | callable |
| [Clear](#fn-clear) | callable |

<a id="fn-overrideweather"></a>
### OverrideWeather


<!-- auto-summary:methods:OverrideWeather -->

> **Summary.** Performs override weather using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void OverrideWeather(FMIAWeatherParams& WeatherParams);
```

**Target:** a live `UMIAWeatherState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WeatherParams` | Output reference | `FMIAWeatherParams&` | [FMIAWeatherParams](MIAWeatherParams.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-clear"></a>
### Clear


<!-- auto-summary:methods:Clear -->

> **Summary.** Clears data or state.

```cpp
UFUNCTION(BlueprintCallable)
void Clear();
```

**Target:** a live `UMIAWeatherState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### WeatherVolumeStates


<!-- auto-summary:fields:WeatherVolumeStates -->

> **Summary.** Collection of weather volume states values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAWeatherVolumeState> WeatherVolumeStates;
```

Connected types: [FMIAWeatherVolumeState](MIAWeatherVolumeState.md).

### ActiveWeatherParams


<!-- auto-summary:fields:ActiveWeatherParams -->

> **Summary.** Stored active weather params value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAWeatherParams ActiveWeatherParams;
```

Connected types: [FMIAWeatherParams](MIAWeatherParams.md).

### ActiveVolumeIndex


<!-- auto-summary:fields:ActiveVolumeIndex -->

> **Summary.** Position of active volume in its collection.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ActiveVolumeIndex;
```

### OverridenVolumeIndex


<!-- auto-summary:fields:OverridenVolumeIndex -->

> **Summary.** Position of overriden volume in its collection.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 OverridenVolumeIndex;
```

### Temperature


<!-- auto-summary:fields:Temperature -->

> **Summary.** Numeric value for temperature.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Temperature;
```

### bWeatherTick


<!-- auto-summary:fields:bWeatherTick -->

> **Summary.** Boolean flag for weather tick.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bWeatherTick;
```

### bOverriden


<!-- auto-summary:fields:bOverriden -->

> **Summary.** Controls whether n is overridden.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bOverriden;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGameInstance](MIAGameInstance.md) | property | `WeatherState` |
