# UMIAGA_Player_AimOffset_Bow

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for ga player aim offset bow.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_AimOffset_Bow">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_AimOffset_Bow : public UMIAGA_Player_AimOffsetBase
```

## Inheritance and interfaces

- [UMIAGA_Player_AimOffsetBase](MIAGA_Player_AimOffsetBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnExpiredRedrawWaitTime](#fn-onexpiredredrawwaittime) | callable |

<a id="fn-onexpiredredrawwaittime"></a>
### OnExpiredRedrawWaitTime


<!-- auto-summary:methods:OnExpiredRedrawWaitTime -->

> **Summary.** Handles the expired redraw wait time event.

```cpp
UFUNCTION(BlueprintCallable)
void OnExpiredRedrawWaitTime();
```

**Target:** a live `UMIAGA_Player_AimOffset_Bow` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### LoopCount_Before


<!-- auto-summary:fields:LoopCount_Before -->

> **Summary.** Numeric value for loop count before.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 LoopCount_Before;
```

### LoopCount_After


<!-- auto-summary:fields:LoopCount_After -->

> **Summary.** Numeric value for loop count after.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 LoopCount_After;
```

### RedrawWaitTime


<!-- auto-summary:fields:RedrawWaitTime -->

> **Summary.** Timing value for redraw wait time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RedrawWaitTime;
```

### IdleToAimMontage


<!-- auto-summary:fields:IdleToAimMontage -->

> **Summary.** Reference to the idle to aim montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* IdleToAimMontage;
```
