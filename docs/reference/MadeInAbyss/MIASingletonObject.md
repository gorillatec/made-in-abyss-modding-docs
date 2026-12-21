# UMIASingletonObject

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASingletonObject">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIASingletonObject : public UObject
```

## Inheritance and interfaces

- `UObject` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetVoiceVolume](#fn-setvoicevolume) | Blueprint implementation event; callable |
| [SetSeVolume](#fn-setsevolume) | Blueprint implementation event; callable |
| [SetMasterVolume](#fn-setmastervolume) | Blueprint implementation event; callable |
| [SetEnvSeVolume](#fn-setenvsevolume) | Blueprint implementation event; callable |
| [SetEnvMuteVolume](#fn-setenvmutevolume) | Blueprint implementation event; callable |
| [PlaySystemSe](#fn-playsystemse) | callable |
| [PlayEnemySe](#fn-playenemyse) | callable |
| [PlayCharacterFootStep](#fn-playcharacterfootstep) | callable |
| [PlayAdvSe](#fn-playadvse) | callable |
| [PlayActionSe](#fn-playactionse) | callable |
| [GetInstance](#fn-getinstance) | pure; static |
| [GetGameBuildDate](#fn-getgamebuilddate) | pure |
| [DeathEvent](#fn-deathevent) | callable |

<a id="fn-setvoicevolume"></a>
### SetVoiceVolume

Header line 48 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void SetVoiceVolume(const float Volume);
```

**Target:** a live `UMIASingletonObject` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Volume` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setsevolume"></a>
### SetSeVolume

Header line 51 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void SetSeVolume(const float Volume);
```

**Target:** a live `UMIASingletonObject` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Volume` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setmastervolume"></a>
### SetMasterVolume

Header line 54 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void SetMasterVolume(const float Volume);
```

**Target:** a live `UMIASingletonObject` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Volume` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setenvsevolume"></a>
### SetEnvSeVolume

Header line 57 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void SetEnvSeVolume(const float Volume);
```

**Target:** a live `UMIASingletonObject` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Volume` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setenvmutevolume"></a>
### SetEnvMuteVolume

Header line 60 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void SetEnvMuteVolume(const float Volume);
```

**Target:** a live `UMIASingletonObject` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Volume` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playsystemse"></a>
### PlaySystemSe

Header line 63 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
UAudioComponent* PlaySystemSe(int32 ID);
```

**Target:** a live `UMIASingletonObject` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `int32` | — |
| Return value | Output | `UAudioComponent*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playenemyse"></a>
### PlayEnemySe

Header line 66 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
UAudioComponent* PlayEnemySe(const AActor* Actor, USoundCue* SoundCue, int32 Kind, int32 ID);
```

**Target:** a live `UMIASingletonObject` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Actor` | Input | `const AActor*` | — |
| `SoundCue` | Input | `USoundCue*` | — |
| `Kind` | Input | `int32` | — |
| `ID` | Input | `int32` | — |
| Return value | Output | `UAudioComponent*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playcharacterfootstep"></a>
### PlayCharacterFootStep

Header line 69 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void PlayCharacterFootStep(const AActor* Actor, bool bIsLeft, bool bIsCrouching, const int32 InSurface);
```

**Target:** a live `UMIASingletonObject` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Actor` | Input | `const AActor*` | — |
| `bIsLeft` | Input | `bool` | — |
| `bIsCrouching` | Input | `bool` | — |
| `InSurface` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playadvse"></a>
### PlayAdvSe

Header line 72 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
UAudioComponent* PlayAdvSe(const int32 ID, const float Volume);
```

**Target:** a live `UMIASingletonObject` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `Volume` | Input | `const float` | — |
| Return value | Output | `UAudioComponent*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playactionse"></a>
### PlayActionSe

Header line 75 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
UAudioComponent* PlayActionSe(const AActor* Actor, int32 Kind, int32 ID, int32 WeaponType);
```

**Target:** a live `UMIASingletonObject` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Actor` | Input | `const AActor*` | — |
| `Kind` | Input | `int32` | — |
| `ID` | Input | `int32` | — |
| `WeaponType` | Input | `int32` | — |
| Return value | Output | `UAudioComponent*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getinstance"></a>
### GetInstance

Header line 78 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static UMIASingletonObject* GetInstance();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `UMIASingletonObject*` | [UMIASingletonObject](MIASingletonObject.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getgamebuilddate"></a>
### GetGameBuildDate

Header line 81 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FString GetGameBuildDate();
```

**Target:** a live `UMIASingletonObject` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FString` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-deathevent"></a>
### DeathEvent

Header line 84 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void DeathEvent(bool bBeforeAnim);
```

**Target:** a live `UMIASingletonObject` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bBeforeAnim` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### SystemSoundAsset

Header line 19 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
USoundCue* SystemSoundAsset;
```

### ActionSoundAsset

Header line 22 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
USoundCue* ActionSoundAsset;
```

### FootstepSoundAsset

Header line 25 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
USoundCue* FootstepSoundAsset;
```

### AdvSoundAsset

Header line 28 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
USoundCue* AdvSoundAsset;
```

### AngelScriptLevel

Header line 31 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAAngelScriptLevel* AngelScriptLevel;
```

Connected types: [AMIAAngelScriptLevel](MIAAngelScriptLevel.md).

### GameoverLevelCommon

Header line 34 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAGameoverLevelCommon* GameoverLevelCommon;
```

Connected types: [AMIAGameoverLevelCommon](MIAGameoverLevelCommon.md).

### GameoverLevelUnique

Header line 37 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAGameoverLevelUnique* GameoverLevelUnique;
```

Connected types: [AMIAGameoverLevelUnique](MIAGameoverLevelUnique.md).

### bSoundfxMuted

Header line 40 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bSoundfxMuted;
```

### DebugFlag

Header line 43 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIADebugFlag DebugFlag;
```

Connected types: [FMIADebugFlag](MIADebugFlag.md).
