# UUSoundObject

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · USoundPlugin** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FUSoundPlugin.USoundObject">Open this type in the interactive class reference</a>

```cpp
class USOUNDPLUGIN_API UUSoundObject : public UObject
```

## Inheritance and interfaces

- `UObject` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [StopVowel](#fn-stopvowel) | callable; static |
| [StopVoice](#fn-stopvoice) | callable; static |
| [StopSe](#fn-stopse) | callable; static |
| [StopMusic](#fn-stopmusic) | callable; static |
| [StopAll](#fn-stopall) | callable; static |
| [StartPlayVowel](#fn-startplayvowel) | callable; static |
| [StartPlayVoice](#fn-startplayvoice) | callable; static |
| [SetVoiceVolume](#fn-setvoicevolume) | callable; static |
| [SetVoicePos3D](#fn-setvoicepos3d) | callable; static |
| [SetVoicePitch](#fn-setvoicepitch) | callable; static |
| [SetVoicePan](#fn-setvoicepan) | callable; static |
| [SetVoiceBaseVolume](#fn-setvoicebasevolume) | callable; static |
| [SetUseVowel](#fn-setusevowel) | callable; static |
| [SetTotalVolume](#fn-settotalvolume) | callable; static |
| [SetSeVolume](#fn-setsevolume) | callable; static |
| [SetSePos3D](#fn-setsepos3d) | callable; static |
| [SetSePitch](#fn-setsepitch) | callable; static |
| [SetSePan](#fn-setsepan) | callable; static |
| [SetSeBaseVolume](#fn-setsebasevolume) | callable; static |
| [SetMusicVolume](#fn-setmusicvolume) | callable; static |
| [SetMusicPos3D](#fn-setmusicpos3d) | callable; static |
| [SetMusicPitch](#fn-setmusicpitch) | callable; static |
| [SetMusicPan](#fn-setmusicpan) | callable; static |
| [SetMusicBaseVolume](#fn-setmusicbasevolume) | callable; static |
| [RestartOutput](#fn-restartoutput) | callable; static |
| [ReceiveTick](#fn-receivetick) | Blueprint implementation event; callable |
| [PlayVowel](#fn-playvowel) | callable; static |
| [PlayVoice](#fn-playvoice) | callable; static |
| [PlaySe](#fn-playse) | callable; static |
| [PlayMusic](#fn-playmusic) | callable; static |
| [PlayAudioComponentWaveByName](#fn-playaudiocomponentwavebyname) | callable; static |
| [PauseOutput](#fn-pauseoutput) | callable; static |
| [LoadSeBank](#fn-loadsebank) | callable; static |
| [IsPlaySeBank](#fn-isplaysebank) | callable; static |
| [IsPlaySe](#fn-isplayse) | callable; static |
| [IsLoadedSeBank](#fn-isloadedsebank) | callable; static |
| [GetVowelVowel](#fn-getvowelvowel) | callable; static |
| [GetVowelInfo](#fn-getvowelinfo) | callable; static |
| [GetVoiceVowel](#fn-getvoicevowel) | callable; static |
| [GetVoiceVolume](#fn-getvoicevolume) | callable; static |
| [GetVoicePos3D](#fn-getvoicepos3d) | callable; static |
| [GetVoicePitch](#fn-getvoicepitch) | callable; static |
| [GetVoicePan](#fn-getvoicepan) | callable; static |
| [GetVoiceInfo](#fn-getvoiceinfo) | callable; static |
| [GetVoiceBaseVolume](#fn-getvoicebasevolume) | callable; static |
| [GetTotalVolume](#fn-gettotalvolume) | callable; static |
| [GetSeVolume](#fn-getsevolume) | callable; static |
| [GetSePos3D](#fn-getsepos3d) | callable; static |
| [GetSePitch](#fn-getsepitch) | callable; static |
| [GetSePan](#fn-getsepan) | callable; static |
| [GetSeInfo](#fn-getseinfo) | callable; static |
| [GetSeBaseVolume](#fn-getsebasevolume) | callable; static |
| [GetPlayVowelList](#fn-getplayvowellist) | callable; static |
| [GetPlayVoiceList](#fn-getplayvoicelist) | callable; static |
| [GetPlaySeList](#fn-getplayselist) | callable; static |
| [GetPlayMusicList](#fn-getplaymusiclist) | callable; static |
| [GetMusicVolume](#fn-getmusicvolume) | callable; static |
| [GetMusicPos3D](#fn-getmusicpos3d) | callable; static |
| [GetMusicPitch](#fn-getmusicpitch) | callable; static |
| [GetMusicPan](#fn-getmusicpan) | callable; static |
| [GetMusicInfo](#fn-getmusicinfo) | callable; static |
| [GetMusicBaseVolume](#fn-getmusicbasevolume) | callable; static |
| [GetLoadedSeBankNum](#fn-getloadedsebanknum) | callable; static |
| [GetLoadedSeBankList](#fn-getloadedsebanklist) | callable; static |
| [FreeSeBank](#fn-freesebank) | callable; static |
| [CheckVowelPlay](#fn-checkvowelplay) | callable; static |
| [CheckVowelEmpty](#fn-checkvowelempty) | callable; static |
| [CheckVoicePlay](#fn-checkvoiceplay) | callable; static |
| [CheckVoiceEmpty](#fn-checkvoiceempty) | callable; static |
| [CheckResumeVowel](#fn-checkresumevowel) | callable; static |
| [CheckResumeVoice](#fn-checkresumevoice) | callable; static |
| [CheckMusicPlay](#fn-checkmusicplay) | callable; static |
| [CanPlayVowel](#fn-canplayvowel) | callable; static |

<a id="fn-stopvowel"></a>
### StopVowel

Header line 17 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void StopVowel(int32 vowel_handle);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `vowel_handle` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-stopvoice"></a>
### StopVoice

Header line 20 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void StopVoice(int32 voice_handle);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `voice_handle` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-stopse"></a>
### StopSe

Header line 23 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void StopSe(int32 se_handle, int32 Fade);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `se_handle` | Input | `int32` | — |
| `Fade` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-stopmusic"></a>
### StopMusic

Header line 26 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void StopMusic(int32 msuic_handle, int32 Fade);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `msuic_handle` | Input | `int32` | — |
| `Fade` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-stopall"></a>
### StopAll

Header line 29 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void StopAll();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-startplayvowel"></a>
### StartPlayVowel

Header line 32 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static bool StartPlayVowel(int32 vowel_handle);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `vowel_handle` | Input | `int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-startplayvoice"></a>
### StartPlayVoice

Header line 35 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static bool StartPlayVoice(int32 voice_handle);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `voice_handle` | Input | `int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setvoicevolume"></a>
### SetVoiceVolume

Header line 38 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void SetVoiceVolume(int32 voice_handle, float Volume, int32 Fade);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `voice_handle` | Input | `int32` | — |
| `Volume` | Input | `float` | — |
| `Fade` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setvoicepos3d"></a>
### SetVoicePos3D

Header line 41 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void SetVoicePos3D(int32 voice_handle, const FVector& pos);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `voice_handle` | Input | `int32` | — |
| `pos` | Input | `const FVector&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setvoicepitch"></a>
### SetVoicePitch

Header line 44 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void SetVoicePitch(int32 voice_handle, float Pitch);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `voice_handle` | Input | `int32` | — |
| `Pitch` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setvoicepan"></a>
### SetVoicePan

Header line 47 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void SetVoicePan(int32 voice_handle, float Pan);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `voice_handle` | Input | `int32` | — |
| `Pan` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setvoicebasevolume"></a>
### SetVoiceBaseVolume

Header line 50 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void SetVoiceBaseVolume(float Volume);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Volume` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setusevowel"></a>
### SetUseVowel

Header line 53 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void SetUseVowel(bool flg);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `flg` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-settotalvolume"></a>
### SetTotalVolume

Header line 56 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void SetTotalVolume(float total_volume);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `total_volume` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setsevolume"></a>
### SetSeVolume

Header line 59 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void SetSeVolume(int32 se_handle, float Volume, int32 Fade);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `se_handle` | Input | `int32` | — |
| `Volume` | Input | `float` | — |
| `Fade` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setsepos3d"></a>
### SetSePos3D

Header line 62 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void SetSePos3D(int32 se_handle, const FVector& pos);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `se_handle` | Input | `int32` | — |
| `pos` | Input | `const FVector&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setsepitch"></a>
### SetSePitch

Header line 65 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void SetSePitch(int32 se_handle, float Pitch);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `se_handle` | Input | `int32` | — |
| `Pitch` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setsepan"></a>
### SetSePan

Header line 68 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void SetSePan(int32 se_handle, float Pan);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `se_handle` | Input | `int32` | — |
| `Pan` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setsebasevolume"></a>
### SetSeBaseVolume

Header line 71 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void SetSeBaseVolume(float Volume);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Volume` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setmusicvolume"></a>
### SetMusicVolume

Header line 74 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void SetMusicVolume(int32 music_handle, float Volume, int32 Fade);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `music_handle` | Input | `int32` | — |
| `Volume` | Input | `float` | — |
| `Fade` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setmusicpos3d"></a>
### SetMusicPos3D

Header line 77 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void SetMusicPos3D(int32 music_handle, const FVector& pos);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `music_handle` | Input | `int32` | — |
| `pos` | Input | `const FVector&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setmusicpitch"></a>
### SetMusicPitch

Header line 80 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void SetMusicPitch(int32 music_handle, float Pitch);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `music_handle` | Input | `int32` | — |
| `Pitch` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setmusicpan"></a>
### SetMusicPan

Header line 83 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void SetMusicPan(int32 music_handle, float Pan);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `music_handle` | Input | `int32` | — |
| `Pan` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setmusicbasevolume"></a>
### SetMusicBaseVolume

Header line 86 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void SetMusicBaseVolume(float Volume);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Volume` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-restartoutput"></a>
### RestartOutput

Header line 89 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void RestartOutput(int32 pause_flg, bool stop_pause_sound);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `pause_flg` | Input | `int32` | — |
| `stop_pause_sound` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-receivetick"></a>
### ReceiveTick

Header line 92 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void ReceiveTick(float DeltaSeconds);
```

**Target:** a live `UUSoundObject` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `DeltaSeconds` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playvowel"></a>
### PlayVowel

Header line 95 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static int32 PlayVowel(int32 vowel_index);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `vowel_index` | Input | `int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playvoice"></a>
### PlayVoice

Header line 98 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static int32 PlayVoice(int32 Index);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playse"></a>
### PlaySe

Header line 101 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static int32 PlaySe(int32 se_id, int32 se_index, float Volume, int32 pri, int32 Fade);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `se_id` | Input | `int32` | — |
| `se_index` | Input | `int32` | — |
| `Volume` | Input | `float` | — |
| `pri` | Input | `int32` | — |
| `Fade` | Input | `int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playmusic"></a>
### PlayMusic

Header line 104 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static int32 PlayMusic(int32 Index, float Volume, int32 Fade);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `int32` | — |
| `Volume` | Input | `float` | — |
| `Fade` | Input | `int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playaudiocomponentwavebyname"></a>
### PlayAudioComponentWaveByName

Header line 107 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static bool PlayAudioComponentWaveByName(UObject* Outter, UAudioComponent* AudioComponent, USoundCue* SoundCueBase, const FString& SoundWaveNameBase, int32 Index, float Volume);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Outter` | Input | `UObject*` | — |
| `AudioComponent` | Input | `UAudioComponent*` | — |
| `SoundCueBase` | Input | `USoundCue*` | — |
| `SoundWaveNameBase` | Input | `const FString&` | — |
| `Index` | Input | `int32` | — |
| `Volume` | Input | `float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-pauseoutput"></a>
### PauseOutput

Header line 110 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void PauseOutput(int32 pause_flg);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `pause_flg` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-loadsebank"></a>
### LoadSeBank

Header line 113 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static bool LoadSeBank(int32 se_id);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `se_id` | Input | `int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isplaysebank"></a>
### IsPlaySeBank

Header line 116 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static bool IsPlaySeBank(int32 se_id);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `se_id` | Input | `int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isplayse"></a>
### IsPlaySe

Header line 119 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static bool IsPlaySe(int32 se_handle);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `se_handle` | Input | `int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isloadedsebank"></a>
### IsLoadedSeBank

Header line 122 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static bool IsLoadedSeBank(int32 se_id);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `se_id` | Input | `int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getvowelvowel"></a>
### GetVowelVowel

Header line 125 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static int32 GetVowelVowel(int32 vowel_handle, bool open_only);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `vowel_handle` | Input | `int32` | — |
| `open_only` | Input | `bool` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getvowelinfo"></a>
### GetVowelInfo

Header line 128 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static bool GetVowelInfo(int32 vowel_handle, UPARAM(Ref) FUSoundInfo& Info);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `vowel_handle` | Input | `int32` | — |
| `Info` | Input reference (UPARAM Ref) | `FUSoundInfo&` | [FUSoundInfo](USoundInfo.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getvoicevowel"></a>
### GetVoiceVowel

Header line 131 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static int32 GetVoiceVowel(int32 voice_handle, bool open_only);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `voice_handle` | Input | `int32` | — |
| `open_only` | Input | `bool` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getvoicevolume"></a>
### GetVoiceVolume

Header line 134 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static float GetVoiceVolume(int32 voice_handle);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `voice_handle` | Input | `int32` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getvoicepos3d"></a>
### GetVoicePos3D

Header line 137 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static bool GetVoicePos3D(int32 voice_handle, UPARAM(Ref) FVector& pos);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `voice_handle` | Input | `int32` | — |
| `pos` | Input reference (UPARAM Ref) | `FVector&` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getvoicepitch"></a>
### GetVoicePitch

Header line 140 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static float GetVoicePitch(int32 voice_handle);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `voice_handle` | Input | `int32` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getvoicepan"></a>
### GetVoicePan

Header line 143 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static float GetVoicePan(int32 voice_handle);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `voice_handle` | Input | `int32` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getvoiceinfo"></a>
### GetVoiceInfo

Header line 146 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static bool GetVoiceInfo(int32 voice_handle, UPARAM(Ref) FUSoundInfo& Info);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `voice_handle` | Input | `int32` | — |
| `Info` | Input reference (UPARAM Ref) | `FUSoundInfo&` | [FUSoundInfo](USoundInfo.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getvoicebasevolume"></a>
### GetVoiceBaseVolume

Header line 149 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static float GetVoiceBaseVolume();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-gettotalvolume"></a>
### GetTotalVolume

Header line 152 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static float GetTotalVolume();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsevolume"></a>
### GetSeVolume

Header line 155 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static float GetSeVolume(int32 se_handle);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `se_handle` | Input | `int32` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsepos3d"></a>
### GetSePos3D

Header line 158 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static bool GetSePos3D(int32 se_handle, UPARAM(Ref) FVector& pos);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `se_handle` | Input | `int32` | — |
| `pos` | Input reference (UPARAM Ref) | `FVector&` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsepitch"></a>
### GetSePitch

Header line 161 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static float GetSePitch(int32 se_handle);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `se_handle` | Input | `int32` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsepan"></a>
### GetSePan

Header line 164 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static float GetSePan(int32 se_handle);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `se_handle` | Input | `int32` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getseinfo"></a>
### GetSeInfo

Header line 167 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static bool GetSeInfo(int32 se_handle, UPARAM(Ref) FUSoundInfo& Info);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `se_handle` | Input | `int32` | — |
| `Info` | Input reference (UPARAM Ref) | `FUSoundInfo&` | [FUSoundInfo](USoundInfo.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsebasevolume"></a>
### GetSeBaseVolume

Header line 170 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static float GetSeBaseVolume();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getplayvowellist"></a>
### GetPlayVowelList

Header line 173 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static int32 GetPlayVowelList(UPARAM(Ref) TArray<FUSoundInfo>& infolist);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `infolist` | Input reference (UPARAM Ref) | `TArray<FUSoundInfo>&` | [FUSoundInfo](USoundInfo.md) |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getplayvoicelist"></a>
### GetPlayVoiceList

Header line 176 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static int32 GetPlayVoiceList(UPARAM(Ref) TArray<FUSoundInfo>& infolist);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `infolist` | Input reference (UPARAM Ref) | `TArray<FUSoundInfo>&` | [FUSoundInfo](USoundInfo.md) |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getplayselist"></a>
### GetPlaySeList

Header line 179 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static int32 GetPlaySeList(UPARAM(Ref) TArray<FUSoundInfo>& infolist);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `infolist` | Input reference (UPARAM Ref) | `TArray<FUSoundInfo>&` | [FUSoundInfo](USoundInfo.md) |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getplaymusiclist"></a>
### GetPlayMusicList

Header line 182 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static int32 GetPlayMusicList(UPARAM(Ref) TArray<FUSoundInfo>& infolist);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `infolist` | Input reference (UPARAM Ref) | `TArray<FUSoundInfo>&` | [FUSoundInfo](USoundInfo.md) |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmusicvolume"></a>
### GetMusicVolume

Header line 185 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static float GetMusicVolume(int32 music_handle);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `music_handle` | Input | `int32` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmusicpos3d"></a>
### GetMusicPos3D

Header line 188 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static bool GetMusicPos3D(int32 music_handle, UPARAM(Ref) FVector& pos);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `music_handle` | Input | `int32` | — |
| `pos` | Input reference (UPARAM Ref) | `FVector&` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmusicpitch"></a>
### GetMusicPitch

Header line 191 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static float GetMusicPitch(int32 music_handle);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `music_handle` | Input | `int32` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmusicpan"></a>
### GetMusicPan

Header line 194 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static float GetMusicPan(int32 music_handle);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `music_handle` | Input | `int32` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmusicinfo"></a>
### GetMusicInfo

Header line 197 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static bool GetMusicInfo(int32 music_handle, UPARAM(Ref) FUSoundInfo& Info);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `music_handle` | Input | `int32` | — |
| `Info` | Input reference (UPARAM Ref) | `FUSoundInfo&` | [FUSoundInfo](USoundInfo.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmusicbasevolume"></a>
### GetMusicBaseVolume

Header line 200 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static float GetMusicBaseVolume();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getloadedsebanknum"></a>
### GetLoadedSeBankNum

Header line 203 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static int32 GetLoadedSeBankNum();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getloadedsebanklist"></a>
### GetLoadedSeBankList

Header line 206 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static int32 GetLoadedSeBankList(UPARAM(Ref) TArray<int32>& sebank_list);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `sebank_list` | Input reference (UPARAM Ref) | `TArray<int32>&` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-freesebank"></a>
### FreeSeBank

Header line 209 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static bool FreeSeBank(int32 se_id);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `se_id` | Input | `int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-checkvowelplay"></a>
### CheckVowelPlay

Header line 212 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static bool CheckVowelPlay(int32 vowel_handle);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `vowel_handle` | Input | `int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-checkvowelempty"></a>
### CheckVowelEmpty

Header line 215 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static bool CheckVowelEmpty(int32 vowel_handle);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `vowel_handle` | Input | `int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-checkvoiceplay"></a>
### CheckVoicePlay

Header line 218 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static bool CheckVoicePlay(int32 voice_handle);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `voice_handle` | Input | `int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-checkvoiceempty"></a>
### CheckVoiceEmpty

Header line 221 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static bool CheckVoiceEmpty(int32 voice_handle);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `voice_handle` | Input | `int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-checkresumevowel"></a>
### CheckResumeVowel

Header line 224 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static bool CheckResumeVowel(int32 vowel_handle);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `vowel_handle` | Input | `int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-checkresumevoice"></a>
### CheckResumeVoice

Header line 227 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static bool CheckResumeVoice(int32 voice_handle);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `voice_handle` | Input | `int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-checkmusicplay"></a>
### CheckMusicPlay

Header line 230 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static bool CheckMusicPlay(int32 music_handle);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `music_handle` | Input | `int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canplayvowel"></a>
### CanPlayVowel

Header line 233 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static bool CanPlayVowel(int32 vowel_index);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `vowel_index` | Input | `int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
