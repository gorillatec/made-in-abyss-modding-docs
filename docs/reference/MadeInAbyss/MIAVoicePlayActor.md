# AMIAVoicePlayActor

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines voice play actor gameplay or editor data and behavior; extends character.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAVoicePlayActor">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAVoicePlayActor : public ACharacter
```

## Inheritance and interfaces

- `ACharacter` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [Stop](#fn-stop) | callable |
| [Play](#fn-play) | callable |
| [IsPlay](#fn-isplay) | pure |

<a id="fn-stop"></a>
### Stop


<!-- auto-summary:methods:Stop -->

> **Summary.** Stops playback through its vowel sound component.

```cpp
UFUNCTION(BlueprintCallable)
bool Stop();
```

**Target:** a live `AMIAVoicePlayActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-play"></a>
### Play


<!-- auto-summary:methods:Play -->

> **Summary.** Requests playback of the specified voice through its vowel sound component.

```cpp
UFUNCTION(BlueprintCallable)
bool Play(const int32 ID);
```

**Target:** a live `AMIAVoicePlayActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isplay"></a>
### IsPlay


<!-- auto-summary:methods:IsPlay -->

> **Summary.** Checks whether the actor’s vowel sound component is playing.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsPlay() const;
```

**Target:** a live `AMIAVoicePlayActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### SoundVowelComponent


<!-- auto-summary:fields:SoundVowelComponent -->

> **Summary.** Reference to the sound vowel component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UUSoundVowelComponent* SoundVowelComponent;
```

Connected types: [UUSoundVowelComponent](../USoundPlugin/USoundVowelComponent.md).
