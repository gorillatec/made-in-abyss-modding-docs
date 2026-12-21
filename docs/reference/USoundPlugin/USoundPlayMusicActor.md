# AUSoundPlayMusicActor

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · USoundPlugin** · Source header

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

Header line 24 · C++ access: `public` · callable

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

Header line 27 · C++ access: `public` · callable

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

Header line 30 · C++ access: `public` · callable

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

Header line 33 · C++ access: `public` · callable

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

Header line 36 · C++ access: `public` · callable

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

Header line 39 · C++ access: `public` · callable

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

Header line 42 · C++ access: `public` · callable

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

Header line 45 · C++ access: `public` · callable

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

Header line 10 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 MusicId;
```

### Volume

Header line 13 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Volume;
```

### Pitch

Header line 16 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Pitch;
```

### Pan

Header line 19 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Pan;
```
