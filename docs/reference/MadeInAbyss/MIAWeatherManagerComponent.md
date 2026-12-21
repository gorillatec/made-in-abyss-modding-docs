# UMIAWeatherManagerComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Coordinates weather objects and lifecycle; extends actor component.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAWeatherManagerComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAWeatherManagerComponent : public UActorComponent
```

## Inheritance and interfaces

- `UActorComponent` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [UpdateActiveWeatherParams](#fn-updateactiveweatherparams) | callable |
| [InitializeWeatherVolumes](#fn-initializeweathervolumes) | callable |
| [InitializeWeatherState](#fn-initializeweatherstate) | callable |
| [GetNumberOfWeatherVolumes](#fn-getnumberofweathervolumes) | pure |
| [GetActiveWeatherVolumeInfo](#fn-getactiveweathervolumeinfo) | pure |

<a id="fn-updateactiveweatherparams"></a>
### UpdateActiveWeatherParams


<!-- auto-summary:methods:UpdateActiveWeatherParams -->

> **Summary.** Updates active weather params.

```cpp
UFUNCTION(BlueprintCallable)
void UpdateActiveWeatherParams(float deltaTime);
```

**Target:** a live `UMIAWeatherManagerComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initializeweathervolumes"></a>
### InitializeWeatherVolumes


<!-- auto-summary:methods:InitializeWeatherVolumes -->

> **Summary.** Initializes weather volumes.

```cpp
UFUNCTION(BlueprintCallable)
void InitializeWeatherVolumes();
```

**Target:** a live `UMIAWeatherManagerComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initializeweatherstate"></a>
### InitializeWeatherState


<!-- auto-summary:methods:InitializeWeatherState -->

> **Summary.** Initializes weather state.

```cpp
UFUNCTION(BlueprintCallable)
void InitializeWeatherState();
```

**Target:** a live `UMIAWeatherManagerComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getnumberofweathervolumes"></a>
### GetNumberOfWeatherVolumes


<!-- auto-summary:methods:GetNumberOfWeatherVolumes -->

> **Summary.** Returns number of weather volumes data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetNumberOfWeatherVolumes() const;
```

**Target:** a live `UMIAWeatherManagerComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getactiveweathervolumeinfo"></a>
### GetActiveWeatherVolumeInfo


<!-- auto-summary:methods:GetActiveWeatherVolumeInfo -->

> **Summary.** Writes the out weather params, out volume index, out weather params.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
void GetActiveWeatherVolumeInfo(FMIAWeatherParams& OutWeatherParams, int32& OutVolumeIndex) const;
```

**Target:** a live `UMIAWeatherManagerComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OutWeatherParams` | Output reference | `FMIAWeatherParams&` | [FMIAWeatherParams](MIAWeatherParams.md) |
| `OutVolumeIndex` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### WeatherVolumes


<!-- auto-summary:fields:WeatherVolumes -->

> **Summary.** Collection of weather volumes values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<AMIAWeatherVolume*> WeatherVolumes;
```

Connected types: [AMIAWeatherVolume](MIAWeatherVolume.md).

### WeatherForecast


<!-- auto-summary:fields:WeatherForecast -->

> **Summary.** Category or mode used for weather forecast.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EWeatherType WeatherForecast;
```

Connected types: [EWeatherType](EWeatherType.md).

### ForecastTime


<!-- auto-summary:fields:ForecastTime -->

> **Summary.** Timing value for forecast time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ForecastTime;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAGameModeBase](MIAGameModeBase.md) | property | `WeatherManager` |
