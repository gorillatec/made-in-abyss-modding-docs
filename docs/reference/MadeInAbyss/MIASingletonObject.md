# UMIASingletonObject

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines singleton object gameplay or editor data and behavior.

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


<!-- auto-summary:methods:SetVoiceVolume -->

> **Summary.** Sets or updates voice volume.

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


<!-- auto-summary:methods:SetSeVolume -->

> **Summary.** Sets or updates se volume.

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


<!-- auto-summary:methods:SetMasterVolume -->

> **Summary.** Sets or updates master volume.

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


<!-- auto-summary:methods:SetEnvSeVolume -->

> **Summary.** Sets or updates env se volume.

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


<!-- auto-summary:methods:SetEnvMuteVolume -->

> **Summary.** Sets or updates env mute volume.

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


<!-- auto-summary:methods:PlaySystemSe -->

> **Summary.** Starts system se playback or behavior.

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


<!-- auto-summary:methods:PlayEnemySe -->

> **Summary.** Starts enemy se.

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


<!-- auto-summary:methods:PlayCharacterFootStep -->

> **Summary.** World types 2 and 4 allow a missing surface.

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


<!-- auto-summary:methods:PlayAdvSe -->

> **Summary.** Replays observed cue parameters using UE audio.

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


<!-- auto-summary:methods:PlayActionSe -->

> **Summary.** Starts action se.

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


<!-- auto-summary:methods:GetInstance -->

> **Summary.** Returns instance.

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


<!-- auto-summary:methods:GetGameBuildDate -->

> **Summary.** Returns game build date.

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


<!-- auto-summary:methods:DeathEvent -->

> **Summary.** Handles death event.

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


<!-- auto-summary:fields:SystemSoundAsset -->

> **Summary.** Reference to the system sound asset object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
USoundCue* SystemSoundAsset;
```

### ActionSoundAsset


<!-- auto-summary:fields:ActionSoundAsset -->

> **Summary.** Reference to the action sound asset object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
USoundCue* ActionSoundAsset;
```

### FootstepSoundAsset


<!-- auto-summary:fields:FootstepSoundAsset -->

> **Summary.** Reference to the footstep sound asset object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
USoundCue* FootstepSoundAsset;
```

### AdvSoundAsset


<!-- auto-summary:fields:AdvSoundAsset -->

> **Summary.** Reference to the adv sound asset object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
USoundCue* AdvSoundAsset;
```

### AngelScriptLevel


<!-- auto-summary:fields:AngelScriptLevel -->

> **Summary.** Reference to the angel script level object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAAngelScriptLevel* AngelScriptLevel;
```

Connected types: [AMIAAngelScriptLevel](MIAAngelScriptLevel.md).

### GameoverLevelCommon


<!-- auto-summary:fields:GameoverLevelCommon -->

> **Summary.** Reference to the gameover level common object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAGameoverLevelCommon* GameoverLevelCommon;
```

Connected types: [AMIAGameoverLevelCommon](MIAGameoverLevelCommon.md).

### GameoverLevelUnique


<!-- auto-summary:fields:GameoverLevelUnique -->

> **Summary.** Reference to the gameover level unique object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAGameoverLevelUnique* GameoverLevelUnique;
```

Connected types: [AMIAGameoverLevelUnique](MIAGameoverLevelUnique.md).

### bSoundfxMuted


<!-- auto-summary:fields:bSoundfxMuted -->

> **Summary.** Boolean flag for soundfx muted.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bSoundfxMuted;
```

### DebugFlag


<!-- auto-summary:fields:DebugFlag -->

> **Summary.** Stored debug flag value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIADebugFlag DebugFlag;
```

Connected types: [FMIADebugFlag](MIADebugFlag.md).
