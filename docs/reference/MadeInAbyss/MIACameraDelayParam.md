# FMIACameraDelayParam

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured camera delay param data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIACameraDelayParam">Open this type in the interactive class reference</a>

```cpp
struct FMIACameraDelayParam
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### DelayTime


<!-- auto-summary:fields:DelayTime -->

> **Summary.** Timing value for delay time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DelayTime;
```

### InterpTime


<!-- auto-summary:fields:InterpTime -->

> **Summary.** Timing value for interp time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float InterpTime;
```

### EasingFunc


<!-- auto-summary:fields:EasingFunc -->

> **Summary.** Stored easing func value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TEnumAsByte<EEasingFunc::Type> EasingFunc;
```

Connected types: [Type](../CascadeExtensionPlugin/ESpaceAxis.md).

### bEnableStateStart


<!-- auto-summary:fields:bEnableStateStart -->

> **Summary.** Controls whether state start is enabled.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bEnableStateStart;
```

### bEnableStateEnd


<!-- auto-summary:fields:bEnableStateEnd -->

> **Summary.** Controls whether state end is enabled.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bEnableStateEnd;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIACameraDelayParamSet](MIACameraDelayParamSet.md) | property | `Params` |
