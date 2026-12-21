# FMIAWeatherParams

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups weather params fields including b room, humidity into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAWeatherParams">Open this type in the interactive class reference</a>

```cpp
struct FMIAWeatherParams
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### WeatherDuration


<!-- auto-summary:fields:WeatherDuration -->

> **Summary.** Timing value for weather duration.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float WeatherDuration;
```

### TransitionDuration


<!-- auto-summary:fields:TransitionDuration -->

> **Summary.** Timing value for transition duration.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float TransitionDuration;
```

### Temperature


<!-- auto-summary:fields:Temperature -->

> **Summary.** Numeric value for temperature.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Temperature;
```

### Humidity


<!-- auto-summary:fields:Humidity -->

> **Summary.** Numeric value for humidity.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Humidity;
```

### WindPower


<!-- auto-summary:fields:WindPower -->

> **Summary.** Numeric value for wind power.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float WindPower;
```

### WindDirection


<!-- auto-summary:fields:WindDirection -->

> **Summary.** Spatial value for wind direction.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator WindDirection;
```

### WeatherType


<!-- auto-summary:fields:WeatherType -->

> **Summary.** Category or mode used for weather type.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EWeatherType WeatherType;
```

Connected types: [EWeatherType](EWeatherType.md).

### Priority


<!-- auto-summary:fields:Priority -->

> **Summary.** Numeric value for priority.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Priority;
```

### bRoom


<!-- auto-summary:fields:bRoom -->

> **Summary.** Boolean flag for room.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bRoom;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAWeatherVolume](MIAWeatherVolume.md) | property | `WeatherParams` |
| [UMIAGameInstance](MIAGameInstance.md) | Input | [EnableEventWeather / WeatherParams](MIAGameInstance.md#fn-enableeventweather) |
| [UMIAGameInstance](MIAGameInstance.md) | property | `EventWeatherParams` |
| [UMIAWeatherManagerComponent](MIAWeatherManagerComponent.md) | Output reference | [GetActiveWeatherVolumeInfo / OutWeatherParams](MIAWeatherManagerComponent.md#fn-getactiveweathervolumeinfo) |
| [UMIAWeatherState](MIAWeatherState.md) | Output reference | [OverrideWeather / WeatherParams](MIAWeatherState.md#fn-overrideweather) |
| [UMIAWeatherState](MIAWeatherState.md) | property | `ActiveWeatherParams` |
