# UUSoundObject

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · USoundPlugin** · Source header

<!-- auto-summary:class -->

> **Summary.** Declares handle-based music, sound-effect, voice and vowel APIs; SDK methods are stubs.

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


<!-- auto-summary:methods:StopVowel -->

> **Summary.** Stops the selected playback handle.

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


<!-- auto-summary:methods:StopVoice -->

> **Summary.** Stops the selected playback handle.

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


<!-- auto-summary:methods:StopSe -->

> **Summary.** Stops the selected playback handle.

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


<!-- auto-summary:methods:StopMusic -->

> **Summary.** Stops the selected playback handle.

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


<!-- auto-summary:methods:StopAll -->

> **Summary.** Stops all sound output.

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


<!-- auto-summary:methods:StartPlayVowel -->

> **Summary.** Starts or resumes the selected paused playback handle.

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


<!-- auto-summary:methods:StartPlayVoice -->

> **Summary.** Starts or resumes the selected paused playback handle.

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


<!-- auto-summary:methods:SetVoiceVolume -->

> **Summary.** Sets the volume of the voice handle, optionally over a fade.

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


<!-- auto-summary:methods:SetVoicePos3D -->

> **Summary.** Sets the world position of the voice handle.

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


<!-- auto-summary:methods:SetVoicePitch -->

> **Summary.** Sets the pitch multiplier of the voice handle.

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


<!-- auto-summary:methods:SetVoicePan -->

> **Summary.** Sets stereo panning of the voice handle.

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


<!-- auto-summary:methods:SetVoiceBaseVolume -->

> **Summary.** Sets the base volume applied to voice output.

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


<!-- auto-summary:methods:SetUseVowel -->

> **Summary.** Enables or disables vowel playback.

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


<!-- auto-summary:methods:SetTotalVolume -->

> **Summary.** Sets the combined sound-plugin output volume.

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


<!-- auto-summary:methods:SetSeVolume -->

> **Summary.** Sets the volume of the sound-effect handle, optionally over a fade.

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


<!-- auto-summary:methods:SetSePos3D -->

> **Summary.** Sets the world position of the sound-effect handle.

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


<!-- auto-summary:methods:SetSePitch -->

> **Summary.** Sets the pitch multiplier of the sound-effect handle.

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


<!-- auto-summary:methods:SetSePan -->

> **Summary.** Sets stereo panning of the sound-effect handle.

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


<!-- auto-summary:methods:SetSeBaseVolume -->

> **Summary.** Sets the base volume applied to sound-effect output.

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


<!-- auto-summary:methods:SetMusicVolume -->

> **Summary.** Sets the volume of the music handle, optionally over a fade.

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


<!-- auto-summary:methods:SetMusicPos3D -->

> **Summary.** Sets the world position of the music handle.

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


<!-- auto-summary:methods:SetMusicPitch -->

> **Summary.** Sets the pitch multiplier of the music handle.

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


<!-- auto-summary:methods:SetMusicPan -->

> **Summary.** Sets stereo panning of the music handle.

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


<!-- auto-summary:methods:SetMusicBaseVolume -->

> **Summary.** Sets the base volume applied to music output.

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


<!-- auto-summary:methods:RestartOutput -->

> **Summary.** Restarts paused sound output and can stop paused sounds.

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


<!-- auto-summary:methods:ReceiveTick -->

> **Summary.** Updates sound-plugin playback state each frame; SDK body is empty.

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


<!-- auto-summary:methods:PlayVowel -->

> **Summary.** Starts indexed vowel playback; SDK body is empty.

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


<!-- auto-summary:methods:PlayVoice -->

> **Summary.** Starts indexed voice playback; SDK body is empty.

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


<!-- auto-summary:methods:PlaySe -->

> **Summary.** Starts a sound effect from a bank and cue index; SDK body is empty.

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


<!-- auto-summary:methods:PlayMusic -->

> **Summary.** Starts indexed music with volume and fade, returning a handle; SDK body is empty.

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


<!-- auto-summary:methods:PlayAudioComponentWaveByName -->

> **Summary.** Plays a named wave on the supplied audio component.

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


<!-- auto-summary:methods:PauseOutput -->

> **Summary.** Changes pause state for selected sound-output groups.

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


<!-- auto-summary:methods:LoadSeBank -->

> **Summary.** Loads the requested sound-effect bank.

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


<!-- auto-summary:methods:IsPlaySeBank -->

> **Summary.** Checks whether any cue in a sound-effect bank is playing.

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


<!-- auto-summary:methods:IsPlaySe -->

> **Summary.** Checks whether the sound-effect handle is playing.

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


<!-- auto-summary:methods:IsLoadedSeBank -->

> **Summary.** Checks whether a sound-effect bank is loaded.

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


<!-- auto-summary:methods:GetVowelVowel -->

> **Summary.** Returns the vowel index associated with the playback handle.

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


<!-- auto-summary:methods:GetVowelInfo -->

> **Summary.** Copies playback metadata for the vowel handle into the output record.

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


<!-- auto-summary:methods:GetVoiceVowel -->

> **Summary.** Returns the vowel index associated with the playback handle.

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


<!-- auto-summary:methods:GetVoiceVolume -->

> **Summary.** Returns the volume of the voice handle.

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


<!-- auto-summary:methods:GetVoicePos3D -->

> **Summary.** Returns the world position of the voice handle.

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


<!-- auto-summary:methods:GetVoicePitch -->

> **Summary.** Returns the pitch multiplier of the voice handle.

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


<!-- auto-summary:methods:GetVoicePan -->

> **Summary.** Returns stereo panning of the voice handle.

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


<!-- auto-summary:methods:GetVoiceInfo -->

> **Summary.** Copies playback metadata for the voice handle into the output record.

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


<!-- auto-summary:methods:GetVoiceBaseVolume -->

> **Summary.** Returns the base volume applied to voice output.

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


<!-- auto-summary:methods:GetTotalVolume -->

> **Summary.** Returns the combined output volume setting.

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


<!-- auto-summary:methods:GetSeVolume -->

> **Summary.** Returns the volume of the sound-effect handle.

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


<!-- auto-summary:methods:GetSePos3D -->

> **Summary.** Returns the world position of the sound-effect handle.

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


<!-- auto-summary:methods:GetSePitch -->

> **Summary.** Returns the pitch multiplier of the sound-effect handle.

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


<!-- auto-summary:methods:GetSePan -->

> **Summary.** Returns stereo panning of the sound-effect handle.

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


<!-- auto-summary:methods:GetSeInfo -->

> **Summary.** Copies playback metadata for the sound-effect handle into the output record.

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


<!-- auto-summary:methods:GetSeBaseVolume -->

> **Summary.** Returns the base volume applied to sound-effect output.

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


<!-- auto-summary:methods:GetPlayVowelList -->

> **Summary.** Copies active vowel playback records into an output list.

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


<!-- auto-summary:methods:GetPlayVoiceList -->

> **Summary.** Copies active voice playback records into an output list.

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


<!-- auto-summary:methods:GetPlaySeList -->

> **Summary.** Copies active se playback records into an output list.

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


<!-- auto-summary:methods:GetPlayMusicList -->

> **Summary.** Copies active music playback records into an output list.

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


<!-- auto-summary:methods:GetMusicVolume -->

> **Summary.** Returns the volume of the music handle.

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


<!-- auto-summary:methods:GetMusicPos3D -->

> **Summary.** Returns the world position of the music handle.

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


<!-- auto-summary:methods:GetMusicPitch -->

> **Summary.** Returns the pitch multiplier of the music handle.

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


<!-- auto-summary:methods:GetMusicPan -->

> **Summary.** Returns stereo panning of the music handle.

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


<!-- auto-summary:methods:GetMusicInfo -->

> **Summary.** Copies playback metadata for the music handle into the output record.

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


<!-- auto-summary:methods:GetMusicBaseVolume -->

> **Summary.** Returns the base volume applied to music output.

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


<!-- auto-summary:methods:GetLoadedSeBankNum -->

> **Summary.** Returns the count of loaded sound-effect banks.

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


<!-- auto-summary:methods:GetLoadedSeBankList -->

> **Summary.** Copies loaded sound-effect bank IDs into the output list.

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


<!-- auto-summary:methods:FreeSeBank -->

> **Summary.** Releases a loaded sound-effect bank.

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


<!-- auto-summary:methods:CheckVowelPlay -->

> **Summary.** Checks whether the vowel handle is active.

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


<!-- auto-summary:methods:CheckVowelEmpty -->

> **Summary.** Checks whether the vowel output channel is empty.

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


<!-- auto-summary:methods:CheckVoicePlay -->

> **Summary.** Checks whether the voice handle is active.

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


<!-- auto-summary:methods:CheckVoiceEmpty -->

> **Summary.** Checks whether the voice output channel is empty.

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


<!-- auto-summary:methods:CheckResumeVowel -->

> **Summary.** Checks whether a paused vowel handle can resume.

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


<!-- auto-summary:methods:CheckResumeVoice -->

> **Summary.** Checks whether a paused voice handle can resume.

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


<!-- auto-summary:methods:CheckMusicPlay -->

> **Summary.** Checks whether the given music handle is active.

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


<!-- auto-summary:methods:CanPlayVowel -->

> **Summary.** Checks whether the requested vowel cue can play.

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
