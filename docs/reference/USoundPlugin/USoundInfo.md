# FUSoundInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · USoundPlugin** · Source header

<!-- auto-summary:class -->

> **Summary.** Playback record containing bank, cue index, handle, priority and timing fields.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FUSoundPlugin.USoundInfo">Open this type in the interactive class reference</a>

```cpp
struct USOUNDPLUGIN_API FUSoundInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Handle


<!-- auto-summary:fields:Handle -->

> **Summary.** Runtime identifier for active playback.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Handle;
```

### Index


<!-- auto-summary:fields:Index -->

> **Summary.** Cue index in the bank.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Index;
```

### bank


<!-- auto-summary:fields:bank -->

> **Summary.** Sound-effect bank identifier.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 bank;
```

### pri


<!-- auto-summary:fields:pri -->

> **Summary.** Playback priority.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 pri;
```

### Time


<!-- auto-summary:fields:Time -->

> **Summary.** Time associated with this playback record.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Time;
```

### play_time


<!-- auto-summary:fields:play_time -->

> **Summary.** Playback-time value stored in this record.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 play_time;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UUSoundObject](USoundObject.md) | Input reference (UPARAM Ref) | [GetMusicInfo / Info](USoundObject.md#fn-getmusicinfo) |
| [UUSoundObject](USoundObject.md) | Input reference (UPARAM Ref) | [GetPlayMusicList / infolist](USoundObject.md#fn-getplaymusiclist) |
| [UUSoundObject](USoundObject.md) | Input reference (UPARAM Ref) | [GetPlaySeList / infolist](USoundObject.md#fn-getplayselist) |
| [UUSoundObject](USoundObject.md) | Input reference (UPARAM Ref) | [GetPlayVoiceList / infolist](USoundObject.md#fn-getplayvoicelist) |
| [UUSoundObject](USoundObject.md) | Input reference (UPARAM Ref) | [GetPlayVowelList / infolist](USoundObject.md#fn-getplayvowellist) |
| [UUSoundObject](USoundObject.md) | Input reference (UPARAM Ref) | [GetSeInfo / Info](USoundObject.md#fn-getseinfo) |
| [UUSoundObject](USoundObject.md) | Input reference (UPARAM Ref) | [GetVoiceInfo / Info](USoundObject.md#fn-getvoiceinfo) |
| [UUSoundObject](USoundObject.md) | Input reference (UPARAM Ref) | [GetVowelInfo / Info](USoundObject.md#fn-getvowelinfo) |
