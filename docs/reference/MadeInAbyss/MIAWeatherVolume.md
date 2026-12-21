# AMIAWeatherVolume

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Applies weather volume behavior to actors in a world area; extends trigger volume.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAWeatherVolume">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAWeatherVolume : public ATriggerVolume
```

## Inheritance and interfaces

- `ATriggerVolume` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetupWeather](#fn-setupweather) | callable |
| [IsActive](#fn-isactive) | pure |
| [EndOverlap](#fn-endoverlap) | callable |
| [BeginOverlap](#fn-beginoverlap) | callable |

<a id="fn-setupweather"></a>
### SetupWeather


<!-- auto-summary:methods:SetupWeather -->

> **Summary.** Configures weather.

```cpp
UFUNCTION(BlueprintCallable)
void SetupWeather(const FMIAWeatherSettings& Settings);
```

**Target:** a live `AMIAWeatherVolume` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Settings` | Input | `const FMIAWeatherSettings&` | [FMIAWeatherSettings](MIAWeatherSettings.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isactive"></a>
### IsActive


<!-- auto-summary:methods:IsActive -->

> **Summary.** Reports whether active is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsActive() const;
```

**Target:** a live `AMIAWeatherVolume` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-endoverlap"></a>
### EndOverlap


<!-- auto-summary:methods:EndOverlap -->

> **Summary.** Performs end overlap using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void EndOverlap(AActor* OverlappedActor, AActor* OtherActor);
```

**Target:** a live `AMIAWeatherVolume` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OverlappedActor` | Input | `AActor*` | — |
| `OtherActor` | Input | `AActor*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-beginoverlap"></a>
### BeginOverlap


<!-- auto-summary:methods:BeginOverlap -->

> **Summary.** Performs begin overlap using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void BeginOverlap(AActor* OverlappedActor, AActor* OtherActor);
```

**Target:** a live `AMIAWeatherVolume` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OverlappedActor` | Input | `AActor*` | — |
| `OtherActor` | Input | `AActor*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### WeatherVolumeNo


<!-- auto-summary:fields:WeatherVolumeNo -->

> **Summary.** Numeric value for weather volume no.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 WeatherVolumeNo;
```

### Priority


<!-- auto-summary:fields:Priority -->

> **Summary.** Numeric value for priority.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Priority;
```

### WeatherParams


<!-- auto-summary:fields:WeatherParams -->

> **Summary.** Collection of weather params values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAWeatherParams> WeatherParams;
```

Connected types: [FMIAWeatherParams](MIAWeatherParams.md).

### bActive


<!-- auto-summary:fields:bActive -->

> **Summary.** Boolean flag for active.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bActive;
```

### WindDirectionArrows


<!-- auto-summary:fields:WindDirectionArrows -->

> **Summary.** Collection of wind direction arrows values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
TArray<UArrowComponent*> WindDirectionArrows;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAWeatherManagerComponent](MIAWeatherManagerComponent.md) | property | `WeatherVolumes` |
