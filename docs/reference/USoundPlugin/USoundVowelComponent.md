# UUSoundVowelComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · USoundPlugin** · Source header

<!-- auto-summary:class -->

> **Summary.** Declares vowel playback and facial morph controls; SDK methods are stubs.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FUSoundPlugin.USoundVowelComponent">Open this type in the interactive class reference</a>

```cpp
class USOUNDPLUGIN_API UUSoundVowelComponent : public UActorComponent
```

## Inheritance and interfaces

- `UActorComponent` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [StopVowel](#fn-stopvowel) | callable |
| [SetVowelMorph](#fn-setvowelmorph) | callable |
| [SetLanuageMode](#fn-setlanuagemode) | callable; static |
| [SetLanguageModeOffset](#fn-setlanguagemodeoffset) | callable; static |
| [SetLanguageModeLangDir](#fn-setlanguagemodelangdir) | callable; static |
| [SetEnableVowelMorph](#fn-setenablevowelmorph) | callable |
| [PlayVowel](#fn-playvowel) | callable |
| [IsPlay](#fn-isplay) | pure |
| [GetVowelPlayerType](#fn-getvowelplayertype) | pure |
| [GetVowelHandle](#fn-getvowelhandle) | pure |
| [GetVowel](#fn-getvowel) | pure |
| [GetLanuageMode](#fn-getlanuagemode) | callable; static |
| [GetLanguageModeLangDir](#fn-getlanguagemodelangdir) | callable; static |
| [FeedbackVolumeByWorld](#fn-feedbackvolumebyworld) | callable; static |
| [FeedbackVolumeByActor](#fn-feedbackvolumebyactor) | callable; static |
| [FeedbackVolume](#fn-feedbackvolume) | callable |

<a id="fn-stopvowel"></a>
### StopVowel


<!-- auto-summary:methods:StopVowel -->

> **Summary.** Stops vowel playback and optionally closes the facial morph.

```cpp
UFUNCTION(BlueprintCallable)
bool StopVowel(bool stop_morph);
```

**Target:** a live `UUSoundVowelComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `stop_morph` | Input | `bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setvowelmorph"></a>
### SetVowelMorph


<!-- auto-summary:methods:SetVowelMorph -->

> **Summary.** Applies the facial morph for a vowel index.

```cpp
UFUNCTION(BlueprintCallable)
void SetVowelMorph(int32 vowel);
```

**Target:** a live `UUSoundVowelComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `vowel` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setlanuagemode"></a>
### SetLanuageMode


<!-- auto-summary:methods:SetLanuageMode -->

> **Summary.** Selects the active voice-language mode.

```cpp
UFUNCTION(BlueprintCallable)
static void SetLanuageMode(int32 lang_mode);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `lang_mode` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setlanguagemodeoffset"></a>
### SetLanguageModeOffset


<!-- auto-summary:methods:SetLanguageModeOffset -->

> **Summary.** Sets the cue-index offset for a language mode.

```cpp
UFUNCTION(BlueprintCallable)
static void SetLanguageModeOffset(int32 lang_mode, int32 Offset);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `lang_mode` | Input | `int32` | — |
| `Offset` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setlanguagemodelangdir"></a>
### SetLanguageModeLangDir


<!-- auto-summary:methods:SetLanguageModeLangDir -->

> **Summary.** Assigns a sound directory to a language mode.

```cpp
UFUNCTION(BlueprintCallable)
static void SetLanguageModeLangDir(int32 lang_mode, const FString& lang_dir);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `lang_mode` | Input | `int32` | — |
| `lang_dir` | Input | `const FString&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setenablevowelmorph"></a>
### SetEnableVowelMorph


<!-- auto-summary:methods:SetEnableVowelMorph -->

> **Summary.** Enables or disables facial vowel morph updates.

```cpp
UFUNCTION(BlueprintCallable)
void SetEnableVowelMorph(bool enable_flg);
```

**Target:** a live `UUSoundVowelComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `enable_flg` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playvowel"></a>
### PlayVowel


<!-- auto-summary:methods:PlayVowel -->

> **Summary.** Plays a vowel cue with position, volume and handle options.

```cpp
UFUNCTION(BlueprintCallable)
bool PlayVowel(int32 Index, bool voice_flg, float Volume, int32 vowel_handle);
```

**Target:** a live `UUSoundVowelComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `int32` | — |
| `voice_flg` | Input | `bool` | — |
| `Volume` | Input | `float` | — |
| `vowel_handle` | Input | `int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isplay"></a>
### IsPlay


<!-- auto-summary:methods:IsPlay -->

> **Summary.** Reports whether a vowel is playing.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsPlay() const;
```

**Target:** a live `UUSoundVowelComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getvowelplayertype"></a>
### GetVowelPlayerType


<!-- auto-summary:methods:GetVowelPlayerType -->

> **Summary.** Returns the playback type used for vowels.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetVowelPlayerType() const;
```

**Target:** a live `UUSoundVowelComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getvowelhandle"></a>
### GetVowelHandle


<!-- auto-summary:methods:GetVowelHandle -->

> **Summary.** Returns the active vowel playback handle.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetVowelHandle() const;
```

**Target:** a live `UUSoundVowelComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getvowel"></a>
### GetVowel


<!-- auto-summary:methods:GetVowel -->

> **Summary.** Returns the selected vowel cue index.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetVowel() const;
```

**Target:** a live `UUSoundVowelComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getlanuagemode"></a>
### GetLanuageMode


<!-- auto-summary:methods:GetLanuageMode -->

> **Summary.** Returns the active voice-language mode.

```cpp
UFUNCTION(BlueprintCallable)
static int32 GetLanuageMode();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getlanguagemodelangdir"></a>
### GetLanguageModeLangDir


<!-- auto-summary:methods:GetLanguageModeLangDir -->

> **Summary.** Returns the sound directory for a language mode.

```cpp
UFUNCTION(BlueprintCallable)
static FString GetLanguageModeLangDir(int32 lang_mode);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `lang_mode` | Input | `int32` | — |
| Return value | Output | `FString` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-feedbackvolumebyworld"></a>
### FeedbackVolumeByWorld


<!-- auto-summary:methods:FeedbackVolumeByWorld -->

> **Summary.** Calculates feedback volume for a world position.

```cpp
UFUNCTION(BlueprintCallable)
static void FeedbackVolumeByWorld(UWorld* World);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `World` | Input | `UWorld*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-feedbackvolumebyactor"></a>
### FeedbackVolumeByActor


<!-- auto-summary:methods:FeedbackVolumeByActor -->

> **Summary.** Calculates feedback volume using an actor’s location.

```cpp
UFUNCTION(BlueprintCallable)
static void FeedbackVolumeByActor(AActor* Actor);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Actor` | Input | `AActor*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-feedbackvolume"></a>
### FeedbackVolume


<!-- auto-summary:methods:FeedbackVolume -->

> **Summary.** Calculates playback volume from configured feedback.

```cpp
UFUNCTION(BlueprintCallable)
void FeedbackVolume();
```

**Target:** a live `UUSoundVowelComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### VowelAudioComponent


<!-- auto-summary:fields:VowelAudioComponent -->

> **Summary.** Audio component used to play the vowel.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UAudioComponent* VowelAudioComponent;
```

### EnableVowelMorph


<!-- auto-summary:fields:EnableVowelMorph -->

> **Summary.** Updates facial morphs during vowel playback.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool EnableVowelMorph;
```

### FaceMesh


<!-- auto-summary:fields:FaceMesh -->

> **Summary.** Skeletal mesh receiving vowel morph updates.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USkeletalMeshComponent* FaceMesh;
```

### SocketName


<!-- auto-summary:fields:SocketName -->

> **Summary.** Socket used for positioned sound playback.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName SocketName;
```

### UseUSoundVoice


<!-- auto-summary:fields:UseUSoundVoice -->

> **Summary.** Routes vowel audio through USound voice handling.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool UseUSoundVoice;
```

### VowelSoundWaveName


<!-- auto-summary:fields:VowelSoundWaveName -->

> **Summary.** Sound-wave name used to resolve vowel playback.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FString VowelSoundWaveName;
```

### VowelSoundCueBase


<!-- auto-summary:fields:VowelSoundCueBase -->

> **Summary.** Sound cue for positioned vowel playback.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
USoundCue* VowelSoundCueBase;
```

### VowelSoundCueBase_NoPos


<!-- auto-summary:fields:VowelSoundCueBase_NoPos -->

> **Summary.** Sound cue when no position is supplied.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
USoundCue* VowelSoundCueBase_NoPos;
```

### UsePosition


<!-- auto-summary:fields:UsePosition -->

> **Summary.** Uses a world position for playback.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool UsePosition;
```

### UISound


<!-- auto-summary:fields:UISound -->

> **Summary.** Routes sound through UI handling.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool UISound;
```

### MorphNameA


<!-- auto-summary:fields:MorphNameA -->

> **Summary.** Morph-target name for vowel A.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName MorphNameA;
```

### MorphNameI


<!-- auto-summary:fields:MorphNameI -->

> **Summary.** Morph-target name for vowel I.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName MorphNameI;
```

### MorphNameU


<!-- auto-summary:fields:MorphNameU -->

> **Summary.** Morph-target name for vowel U.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName MorphNameU;
```

### MorphNameE


<!-- auto-summary:fields:MorphNameE -->

> **Summary.** Morph-target name for vowel E.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName MorphNameE;
```

### MorphNameO


<!-- auto-summary:fields:MorphNameO -->

> **Summary.** Morph-target name for vowel O.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName MorphNameO;
```

### OneTargetOnly


<!-- auto-summary:fields:OneTargetOnly -->

> **Summary.** Allows only one vowel morph target to be active.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool OneTargetOnly;
```

### MorphOpenSpeed


<!-- auto-summary:fields:MorphOpenSpeed -->

> **Summary.** Speed for opening the mouth morph.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MorphOpenSpeed;
```

### MorphCloseSpeed


<!-- auto-summary:fields:MorphCloseSpeed -->

> **Summary.** Speed for returning the mouth to a closed pose.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MorphCloseSpeed;
```

### MorphOpenWait


<!-- auto-summary:fields:MorphOpenWait -->

> **Summary.** Delay before the open-morph phase.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MorphOpenWait;
```

### MorphNormalize


<!-- auto-summary:fields:MorphNormalize -->

> **Summary.** Normalizes the selected morph-target weights.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool MorphNormalize;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAAISupporterBase](../MadeInAbyss/MIAAISupporterBase.md) | property | `USoundVowelComponent` |
| [AMIASeekerBase](../MadeInAbyss/MIASeekerBase.md) | property | `USoundVowelComponent` |
| [AMIAVoicePlayActor](../MadeInAbyss/MIAVoicePlayActor.md) | property | `SoundVowelComponent` |
| [UMIACharacterInterface](../MadeInAbyss/MIACharacterInterface.md) | returns | [GetUSoundVowelComponent](../MadeInAbyss/MIACharacterInterface.md#fn-getusoundvowelcomponent) |
