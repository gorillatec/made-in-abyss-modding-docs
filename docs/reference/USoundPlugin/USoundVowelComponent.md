# UUSoundVowelComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · USoundPlugin** · Source header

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

Header line 78 · C++ access: `public` · callable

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

Header line 81 · C++ access: `public` · callable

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

Header line 84 · C++ access: `public` · callable; static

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

Header line 87 · C++ access: `public` · callable; static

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

Header line 90 · C++ access: `public` · callable; static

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

Header line 93 · C++ access: `public` · callable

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

Header line 96 · C++ access: `public` · callable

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

Header line 99 · C++ access: `public` · pure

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

Header line 102 · C++ access: `public` · pure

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

Header line 105 · C++ access: `public` · pure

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

Header line 108 · C++ access: `public` · pure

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

Header line 111 · C++ access: `public` · callable; static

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

Header line 114 · C++ access: `public` · callable; static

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

Header line 117 · C++ access: `public` · callable; static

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

Header line 120 · C++ access: `public` · callable; static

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

Header line 123 · C++ access: `public` · callable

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

Header line 16 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UAudioComponent* VowelAudioComponent;
```

### EnableVowelMorph

Header line 19 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool EnableVowelMorph;
```

### FaceMesh

Header line 22 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USkeletalMeshComponent* FaceMesh;
```

### SocketName

Header line 25 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName SocketName;
```

### UseUSoundVoice

Header line 28 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool UseUSoundVoice;
```

### VowelSoundWaveName

Header line 31 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FString VowelSoundWaveName;
```

### VowelSoundCueBase

Header line 34 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
USoundCue* VowelSoundCueBase;
```

### VowelSoundCueBase_NoPos

Header line 37 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
USoundCue* VowelSoundCueBase_NoPos;
```

### UsePosition

Header line 40 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool UsePosition;
```

### UISound

Header line 43 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool UISound;
```

### MorphNameA

Header line 46 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName MorphNameA;
```

### MorphNameI

Header line 49 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName MorphNameI;
```

### MorphNameU

Header line 52 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName MorphNameU;
```

### MorphNameE

Header line 55 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName MorphNameE;
```

### MorphNameO

Header line 58 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName MorphNameO;
```

### OneTargetOnly

Header line 61 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool OneTargetOnly;
```

### MorphOpenSpeed

Header line 64 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MorphOpenSpeed;
```

### MorphCloseSpeed

Header line 67 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MorphCloseSpeed;
```

### MorphOpenWait

Header line 70 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MorphOpenWait;
```

### MorphNormalize

Header line 73 · C++ `public` · read/write in Blueprint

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
