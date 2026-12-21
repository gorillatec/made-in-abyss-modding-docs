# FMIAWeatherParams

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAWeatherParams">Open this type in the interactive class reference</a>

```cpp
struct FMIAWeatherParams
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### WeatherDuration

Header line 11 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float WeatherDuration;
```

### TransitionDuration

Header line 14 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float TransitionDuration;
```

### Temperature

Header line 17 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Temperature;
```

### Humidity

Header line 20 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Humidity;
```

### WindPower

Header line 23 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float WindPower;
```

### WindDirection

Header line 26 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator WindDirection;
```

### WeatherType

Header line 29 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EWeatherType WeatherType;
```

Connected types: [EWeatherType](EWeatherType.md).

### Priority

Header line 32 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Priority;
```

### bRoom

Header line 35 · C++ `public` · read/write in Blueprint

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
