# EUSoundPauseEnum

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · USoundPlugin** · Source header

<!-- auto-summary:class -->

> **Summary.** Bit flags selecting music, voice, sound-effects, vowels or all output to pause.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FUSoundPlugin.EUSoundPauseEnum">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EUSoundPauseEnum : uint8 {
    NONE,
    MUSIC,
    VOICE,
    SE = 4,
    VOWEL = 8,
    ALL = 255,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.
