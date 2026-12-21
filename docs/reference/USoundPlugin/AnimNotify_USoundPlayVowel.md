# UAnimNotify_USoundPlayVowel

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · USoundPlugin** · Source header

<!-- auto-summary:class -->

> **Summary.** Animation notify that requests a vowel sound and optional facial response.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FUSoundPlugin.AnimNotify_USoundPlayVowel">Open this type in the interactive class reference</a>

```cpp
class USOUNDPLUGIN_API UAnimNotify_USoundPlayVowel : public UAnimNotify
```

## Inheritance and interfaces

- `UAnimNotify` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Sound


<!-- auto-summary:fields:Sound -->

> **Summary.** Optional sound asset for the vowel cue.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
USoundBase* Sound;
```

### Index


<!-- auto-summary:fields:Index -->

> **Summary.** Vowel cue index.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Index;
```

### Volume


<!-- auto-summary:fields:Volume -->

> **Summary.** Playback volume.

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

### bFollow


<!-- auto-summary:fields:bFollow -->

> **Summary.** Makes playback follow its attached actor.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bFollow: 1;
```

### AttachName


<!-- auto-summary:fields:AttachName -->

> **Summary.** Socket or bone used for attached playback.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName AttachName;
```
