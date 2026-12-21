# AMIAWeatherVolume

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 32 · C++ access: `public` · callable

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

Header line 35 · C++ access: `public` · pure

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

Header line 38 · C++ access: `public` · callable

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

Header line 41 · C++ access: `public` · callable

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

Header line 15 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 WeatherVolumeNo;
```

### Priority

Header line 18 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Priority;
```

### WeatherParams

Header line 21 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAWeatherParams> WeatherParams;
```

Connected types: [FMIAWeatherParams](MIAWeatherParams.md).

### bActive

Header line 24 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bActive;
```

### WindDirectionArrows

Header line 27 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
TArray<UArrowComponent*> WindDirectionArrows;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAWeatherManagerComponent](MIAWeatherManagerComponent.md) | property | `WeatherVolumes` |
