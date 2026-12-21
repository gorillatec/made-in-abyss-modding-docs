# AUSoundTestActor

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · USoundPlugin** · Source header

<!-- auto-summary:class -->

> **Summary.** Declares interactive sound, voice, vowel and music test controls; SDK methods are stubs.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FUSoundPlugin.USoundTestActor">Open this type in the interactive class reference</a>

```cpp
class USOUNDPLUGIN_API AUSoundTestActor : public AActor
```

## Inheritance and interfaces

- `AActor` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [StopVowel](#fn-stopvowel) | callable |
| [StopVoice](#fn-stopvoice) | callable |
| [StopUSound](#fn-stopusound) | callable |
| [StopSe](#fn-stopse) | callable |
| [StopMusicSoundCue](#fn-stopmusicsoundcue) | callable |
| [StopMusic](#fn-stopmusic) | callable |
| [PrevVowelID](#fn-prevvowelid) | callable |
| [PrevVoiceID](#fn-prevvoiceid) | callable |
| [PrevSeID](#fn-prevseid) | callable |
| [PrevMusicID](#fn-prevmusicid) | callable |
| [PlayVowel](#fn-playvowel) | callable |
| [PlayVoice](#fn-playvoice) | callable |
| [PlayUSound](#fn-playusound) | callable |
| [PlaySe](#fn-playse) | callable |
| [PlayMusicSoundCue](#fn-playmusicsoundcue) | callable |
| [PlayMusic](#fn-playmusic) | callable |
| [NextVowelID](#fn-nextvowelid) | callable |
| [NextVoiceID](#fn-nextvoiceid) | callable |
| [NextSeID](#fn-nextseid) | callable |
| [NextMusicID](#fn-nextmusicid) | callable |
| [MenuUp](#fn-menuup) | callable |
| [MenuRight](#fn-menuright) | callable |
| [MenuOn](#fn-menuon) | callable |
| [MenuOk](#fn-menuok) | callable |
| [MenuLeft](#fn-menuleft) | callable |
| [MenuDown](#fn-menudown) | callable |
| [MenuCancel](#fn-menucancel) | callable |

<a id="fn-stopvowel"></a>
### StopVowel


<!-- auto-summary:methods:StopVowel -->

> **Summary.** Stops the selected vowel test sound.

```cpp
UFUNCTION(BlueprintCallable)
void StopVowel();
```

**Target:** a live `AUSoundTestActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-stopvoice"></a>
### StopVoice


<!-- auto-summary:methods:StopVoice -->

> **Summary.** Stops the selected voice test sound.

```cpp
UFUNCTION(BlueprintCallable)
void StopVoice();
```

**Target:** a live `AUSoundTestActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-stopusound"></a>
### StopUSound


<!-- auto-summary:methods:StopUSound -->

> **Summary.** Stops the selected usound test sound.

```cpp
UFUNCTION(BlueprintCallable)
void StopUSound();
```

**Target:** a live `AUSoundTestActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-stopse"></a>
### StopSe


<!-- auto-summary:methods:StopSe -->

> **Summary.** Stops the selected se test sound.

```cpp
UFUNCTION(BlueprintCallable)
void StopSe();
```

**Target:** a live `AUSoundTestActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-stopmusicsoundcue"></a>
### StopMusicSoundCue


<!-- auto-summary:methods:StopMusicSoundCue -->

> **Summary.** Stops the selected music sound cue test sound.

```cpp
UFUNCTION(BlueprintCallable)
void StopMusicSoundCue();
```

**Target:** a live `AUSoundTestActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-stopmusic"></a>
### StopMusic


<!-- auto-summary:methods:StopMusic -->

> **Summary.** Stops the selected music test sound.

```cpp
UFUNCTION(BlueprintCallable)
void StopMusic();
```

**Target:** a live `AUSoundTestActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-prevvowelid"></a>
### PrevVowelID


<!-- auto-summary:methods:PrevVowelID -->

> **Summary.** Selects the previous vowel cue ID.

```cpp
UFUNCTION(BlueprintCallable)
void PrevVowelID();
```

**Target:** a live `AUSoundTestActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-prevvoiceid"></a>
### PrevVoiceID


<!-- auto-summary:methods:PrevVoiceID -->

> **Summary.** Selects the previous voice cue ID.

```cpp
UFUNCTION(BlueprintCallable)
void PrevVoiceID();
```

**Target:** a live `AUSoundTestActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-prevseid"></a>
### PrevSeID


<!-- auto-summary:methods:PrevSeID -->

> **Summary.** Selects the previous se cue ID.

```cpp
UFUNCTION(BlueprintCallable)
void PrevSeID();
```

**Target:** a live `AUSoundTestActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-prevmusicid"></a>
### PrevMusicID


<!-- auto-summary:methods:PrevMusicID -->

> **Summary.** Selects the previous music cue ID.

```cpp
UFUNCTION(BlueprintCallable)
void PrevMusicID();
```

**Target:** a live `AUSoundTestActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playvowel"></a>
### PlayVowel


<!-- auto-summary:methods:PlayVowel -->

> **Summary.** Starts the selected vowel test sound.

```cpp
UFUNCTION(BlueprintCallable)
void PlayVowel();
```

**Target:** a live `AUSoundTestActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playvoice"></a>
### PlayVoice


<!-- auto-summary:methods:PlayVoice -->

> **Summary.** Starts the selected voice test sound.

```cpp
UFUNCTION(BlueprintCallable)
void PlayVoice();
```

**Target:** a live `AUSoundTestActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playusound"></a>
### PlayUSound


<!-- auto-summary:methods:PlayUSound -->

> **Summary.** Starts the selected usound test sound.

```cpp
UFUNCTION(BlueprintCallable)
void PlayUSound();
```

**Target:** a live `AUSoundTestActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playse"></a>
### PlaySe


<!-- auto-summary:methods:PlaySe -->

> **Summary.** Starts the selected se test sound.

```cpp
UFUNCTION(BlueprintCallable)
void PlaySe();
```

**Target:** a live `AUSoundTestActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playmusicsoundcue"></a>
### PlayMusicSoundCue


<!-- auto-summary:methods:PlayMusicSoundCue -->

> **Summary.** Starts the selected music sound cue test sound.

```cpp
UFUNCTION(BlueprintCallable)
void PlayMusicSoundCue();
```

**Target:** a live `AUSoundTestActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playmusic"></a>
### PlayMusic


<!-- auto-summary:methods:PlayMusic -->

> **Summary.** Starts the selected music test sound.

```cpp
UFUNCTION(BlueprintCallable)
void PlayMusic();
```

**Target:** a live `AUSoundTestActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-nextvowelid"></a>
### NextVowelID


<!-- auto-summary:methods:NextVowelID -->

> **Summary.** Advances the selected vowel cue ID.

```cpp
UFUNCTION(BlueprintCallable)
void NextVowelID();
```

**Target:** a live `AUSoundTestActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-nextvoiceid"></a>
### NextVoiceID


<!-- auto-summary:methods:NextVoiceID -->

> **Summary.** Advances the selected voice cue ID.

```cpp
UFUNCTION(BlueprintCallable)
void NextVoiceID();
```

**Target:** a live `AUSoundTestActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-nextseid"></a>
### NextSeID


<!-- auto-summary:methods:NextSeID -->

> **Summary.** Advances the selected se cue ID.

```cpp
UFUNCTION(BlueprintCallable)
void NextSeID();
```

**Target:** a live `AUSoundTestActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-nextmusicid"></a>
### NextMusicID


<!-- auto-summary:methods:NextMusicID -->

> **Summary.** Advances the selected music cue ID.

```cpp
UFUNCTION(BlueprintCallable)
void NextMusicID();
```

**Target:** a live `AUSoundTestActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-menuup"></a>
### MenuUp


<!-- auto-summary:methods:MenuUp -->

> **Summary.** Moves focus to the previous option.

```cpp
UFUNCTION(BlueprintCallable)
void MenuUp();
```

**Target:** a live `AUSoundTestActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-menuright"></a>
### MenuRight


<!-- auto-summary:methods:MenuRight -->

> **Summary.** Selects the next value.

```cpp
UFUNCTION(BlueprintCallable)
void MenuRight();
```

**Target:** a live `AUSoundTestActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-menuon"></a>
### MenuOn


<!-- auto-summary:methods:MenuOn -->

> **Summary.** Opens the sound test menu.

```cpp
UFUNCTION(BlueprintCallable)
void MenuOn();
```

**Target:** a live `AUSoundTestActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-menuok"></a>
### MenuOk


<!-- auto-summary:methods:MenuOk -->

> **Summary.** Confirms the focused sound-test option.

```cpp
UFUNCTION(BlueprintCallable)
void MenuOk();
```

**Target:** a live `AUSoundTestActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-menuleft"></a>
### MenuLeft


<!-- auto-summary:methods:MenuLeft -->

> **Summary.** Selects the previous value.

```cpp
UFUNCTION(BlueprintCallable)
void MenuLeft();
```

**Target:** a live `AUSoundTestActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-menudown"></a>
### MenuDown


<!-- auto-summary:methods:MenuDown -->

> **Summary.** Moves focus to the next option.

```cpp
UFUNCTION(BlueprintCallable)
void MenuDown();
```

**Target:** a live `AUSoundTestActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-menucancel"></a>
### MenuCancel


<!-- auto-summary:methods:MenuCancel -->

> **Summary.** Cancels the current menu action.

```cpp
UFUNCTION(BlueprintCallable)
void MenuCancel();
```

**Target:** a live `AUSoundTestActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### MusicId


<!-- auto-summary:fields:MusicId -->

> **Summary.** Current music cue identifier.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 MusicId;
```

### VoiceId


<!-- auto-summary:fields:VoiceId -->

> **Summary.** Current voice cue identifier.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 VoiceId;
```

### SeBank


<!-- auto-summary:fields:SeBank -->

> **Summary.** Current sound-effect bank identifier.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 SeBank;
```

### SeId


<!-- auto-summary:fields:SeId -->

> **Summary.** Current sound-effect cue identifier.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 SeId;
```

### VowelId


<!-- auto-summary:fields:VowelId -->

> **Summary.** Current vowel cue identifier.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 VowelId;
```

### SoundCueId


<!-- auto-summary:fields:SoundCueId -->

> **Summary.** Current standalone sound-cue identifier.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 SoundCueId;
```

### MusicSoundWaveName


<!-- auto-summary:fields:MusicSoundWaveName -->

> **Summary.** Optional sound-wave name for the music test.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FString MusicSoundWaveName;
```

### VowelSoundWaveName


<!-- auto-summary:fields:VowelSoundWaveName -->

> **Summary.** Optional sound-wave name for the vowel test.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FString VowelSoundWaveName;
```

### MusicSoundCueBase


<!-- auto-summary:fields:MusicSoundCueBase -->

> **Summary.** Optional sound cue for the music test.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
USoundCue* MusicSoundCueBase;
```

### VowelSoundCueBase


<!-- auto-summary:fields:VowelSoundCueBase -->

> **Summary.** Optional sound cue for the vowel test.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
USoundCue* VowelSoundCueBase;
```

### FaceActor


<!-- auto-summary:fields:FaceActor -->

> **Summary.** Actor whose face can receive vowel morph updates.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AActor* FaceActor;
```
