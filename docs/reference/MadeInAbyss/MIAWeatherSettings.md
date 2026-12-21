# FMIAWeatherSettings

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups weather settings fields including b room, climate no into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAWeatherSettings">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIAWeatherSettings : public FTableRowBase
```

## Inheritance and interfaces

- `FTableRowBase` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### MapNo


<!-- auto-summary:fields:MapNo -->

> **Summary.** Numeric value for map no.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 MapNo;
```

### CylinderNo


<!-- auto-summary:fields:CylinderNo -->

> **Summary.** Numeric value for cylinder no.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 CylinderNo;
```

### ClimateNo


<!-- auto-summary:fields:ClimateNo -->

> **Summary.** Numeric value for climate no.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ClimateNo;
```

### CylinderPriority


<!-- auto-summary:fields:CylinderPriority -->

> **Summary.** Numeric value for cylinder priority.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 CylinderPriority;
```

### WeatherDuration


<!-- auto-summary:fields:WeatherDuration -->

> **Summary.** Timing value for weather duration.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 WeatherDuration;
```

### TransitionDuration


<!-- auto-summary:fields:TransitionDuration -->

> **Summary.** Timing value for transition duration.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 TransitionDuration;
```

### WeatherType


<!-- auto-summary:fields:WeatherType -->

> **Summary.** Category or mode used for weather type.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EWeatherType WeatherType;
```

Connected types: [EWeatherType](EWeatherType.md).

### Temperature


<!-- auto-summary:fields:Temperature -->

> **Summary.** Numeric value for temperature.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Temperature;
```

### Humidity


<!-- auto-summary:fields:Humidity -->

> **Summary.** Numeric value for humidity.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Humidity;
```

### WindPower


<!-- auto-summary:fields:WindPower -->

> **Summary.** Numeric value for wind power.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 WindPower;
```

### WindDirection


<!-- auto-summary:fields:WindDirection -->

> **Summary.** Spatial value for wind direction.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EWindDirection WindDirection;
```

Connected types: [EWindDirection](EWindDirection.md).

### WindDirectionYaw


<!-- auto-summary:fields:WindDirectionYaw -->

> **Summary.** Numeric value for wind direction yaw.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 WindDirectionYaw;
```

### WindDirectionPitch


<!-- auto-summary:fields:WindDirectionPitch -->

> **Summary.** Numeric value for wind direction pitch.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 WindDirectionPitch;
```

### PriorityOverride


<!-- auto-summary:fields:PriorityOverride -->

> **Summary.** Numeric value for priority override.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 PriorityOverride;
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
| [AMIAWeatherVolume](MIAWeatherVolume.md) | Input | [SetupWeather / Settings](MIAWeatherVolume.md#fn-setupweather) |
