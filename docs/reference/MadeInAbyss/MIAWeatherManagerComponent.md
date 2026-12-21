# UMIAWeatherManagerComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 25 · C++ access: `public` · callable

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

Header line 28 · C++ access: `public` · callable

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

Header line 31 · C++ access: `public` · callable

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

Header line 34 · C++ access: `public` · pure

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

Header line 37 · C++ access: `public` · pure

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

Header line 14 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<AMIAWeatherVolume*> WeatherVolumes;
```

Connected types: [AMIAWeatherVolume](MIAWeatherVolume.md).

### WeatherForecast

Header line 17 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EWeatherType WeatherForecast;
```

Connected types: [EWeatherType](EWeatherType.md).

### ForecastTime

Header line 20 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ForecastTime;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAGameModeBase](MIAGameModeBase.md) | property | `WeatherManager` |
