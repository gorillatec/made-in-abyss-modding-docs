# AUSoundPlayMusicActor

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · USoundPlugin** · Source header

<!-- auto-summary:class -->

> **Summary.** Actor API for playing and adjusting music; SDK methods are stubs.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FUSoundPlugin.USoundPlayMusicActor">Open this type in the interactive class reference</a>

```cpp
class USOUNDPLUGIN_API AUSoundPlayMusicActor : public AActor
```

## Inheritance and interfaces

- `AActor` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [StopMusic](#fn-stopmusic) | callable |
| [SetMusicVol](#fn-setmusicvol) | callable |
| [SetMusicPitch](#fn-setmusicpitch) | callable |
| [SetMusicPan](#fn-setmusicpan) | callable |
| [ResetMusicVol](#fn-resetmusicvol) | callable |
| [ResetMusicPitch](#fn-resetmusicpitch) | callable |
| [ResetMusicPan](#fn-resetmusicpan) | callable |
| [PlayMusic](#fn-playmusic) | callable |

<a id="fn-stopmusic"></a>
### StopMusic


<!-- auto-summary:methods:StopMusic -->

> **Summary.** Stops its active music playback.

```cpp
UFUNCTION(BlueprintCallable)
void StopMusic();
```

**Target:** a live `AUSoundPlayMusicActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setmusicvol"></a>
### SetMusicVol


<!-- auto-summary:methods:SetMusicVol -->

> **Summary.** Sets volume for its music.

```cpp
UFUNCTION(BlueprintCallable)
void SetMusicVol();
```

**Target:** a live `AUSoundPlayMusicActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setmusicpitch"></a>
### SetMusicPitch


<!-- auto-summary:methods:SetMusicPitch -->

> **Summary.** Sets pitch for its music.

```cpp
UFUNCTION(BlueprintCallable)
void SetMusicPitch();
```

**Target:** a live `AUSoundPlayMusicActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setmusicpan"></a>
### SetMusicPan


<!-- auto-summary:methods:SetMusicPan -->

> **Summary.** Sets stereo panning for its music.

```cpp
UFUNCTION(BlueprintCallable)
void SetMusicPan();
```

**Target:** a live `AUSoundPlayMusicActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-resetmusicvol"></a>
### ResetMusicVol


<!-- auto-summary:methods:ResetMusicVol -->

> **Summary.** Resets music volume.

```cpp
UFUNCTION(BlueprintCallable)
void ResetMusicVol();
```

**Target:** a live `AUSoundPlayMusicActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-resetmusicpitch"></a>
### ResetMusicPitch


<!-- auto-summary:methods:ResetMusicPitch -->

> **Summary.** Resets music pitch.

```cpp
UFUNCTION(BlueprintCallable)
void ResetMusicPitch();
```

**Target:** a live `AUSoundPlayMusicActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-resetmusicpan"></a>
### ResetMusicPan


<!-- auto-summary:methods:ResetMusicPan -->

> **Summary.** Resets music panning.

```cpp
UFUNCTION(BlueprintCallable)
void ResetMusicPan();
```

**Target:** a live `AUSoundPlayMusicActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playmusic"></a>
### PlayMusic


<!-- auto-summary:methods:PlayMusic -->

> **Summary.** Starts the configured music entry.

```cpp
UFUNCTION(BlueprintCallable)
void PlayMusic(int32 Index);
```

**Target:** a live `AUSoundPlayMusicActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### MusicId


<!-- auto-summary:fields:MusicId -->

> **Summary.** Music entry played by this actor.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 MusicId;
```

### Volume


<!-- auto-summary:fields:Volume -->

> **Summary.** Music volume.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Volume;
```

### Pitch


<!-- auto-summary:fields:Pitch -->

> **Summary.** Playback pitch multiplier.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Pitch;
```

### Pan


<!-- auto-summary:fields:Pan -->

> **Summary.** Stereo position of the actor’s music.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Pan;
```
