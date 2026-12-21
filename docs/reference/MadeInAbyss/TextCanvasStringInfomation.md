# FTextCanvasStringInfomation

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured text canvas string infomation data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.TextCanvasStringInfomation">Open this type in the interactive class reference</a>

```cpp
struct FTextCanvasStringInfomation
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### BaseMessage


<!-- auto-summary:fields:BaseMessage -->

> **Summary.** Text used for base message.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FString BaseMessage;
```

### BaseWidth


<!-- auto-summary:fields:BaseWidth -->

> **Summary.** Spatial limit or size for base width.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float BaseWidth;
```

### Rubys


<!-- auto-summary:fields:Rubys -->

> **Summary.** Collection of rubys values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FRubyInfomation> Rubys;
```

Connected types: [FRubyInfomation](RubyInfomation.md).
