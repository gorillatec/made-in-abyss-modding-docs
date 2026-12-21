# UMIAGA_Player_DamageKnockdown

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for ga player damage knockdown.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_DamageKnockdown">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_DamageKnockdown : public UMIAGA_PlayerBase
```

## Inheritance and interfaces

- [UMIAGA_PlayerBase](MIAGA_PlayerBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnTick](#fn-ontick) | callable |
| [OnPlayMontageCompleted](#fn-onplaymontagecompleted) | callable |
| [OnExpiredDelay](#fn-onexpireddelay) | callable |

<a id="fn-ontick"></a>
### OnTick


<!-- auto-summary:methods:OnTick -->

> **Summary.** Handles the tick event.

```cpp
UFUNCTION(BlueprintCallable)
void OnTick(float deltaTime);
```

**Target:** a live `UMIAGA_Player_DamageKnockdown` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onplaymontagecompleted"></a>
### OnPlayMontageCompleted


<!-- auto-summary:methods:OnPlayMontageCompleted -->

> **Summary.** Handles the play montage completed event.

```cpp
UFUNCTION(BlueprintCallable)
void OnPlayMontageCompleted();
```

**Target:** a live `UMIAGA_Player_DamageKnockdown` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onexpireddelay"></a>
### OnExpiredDelay


<!-- auto-summary:methods:OnExpiredDelay -->

> **Summary.** Handles the expired delay event.

```cpp
UFUNCTION(BlueprintCallable)
void OnExpiredDelay();
```

**Target:** a live `UMIAGA_Player_DamageKnockdown` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### MidiumKnockdownDurationTime


<!-- auto-summary:fields:MidiumKnockdownDurationTime -->

> **Summary.** Timing value for midium knockdown duration time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MidiumKnockdownDurationTime;
```

### LargeKnockdownDurationTime


<!-- auto-summary:fields:LargeKnockdownDurationTime -->

> **Summary.** Timing value for large knockdown duration time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LargeKnockdownDurationTime;
```

### ExLargeKnockdownDurationTime


<!-- auto-summary:fields:ExLargeKnockdownDurationTime -->

> **Summary.** Timing value for ex large knockdown duration time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ExLargeKnockdownDurationTime;
```

### PlayingMontage


<!-- auto-summary:fields:PlayingMontage -->

> **Summary.** Reference to the playing montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* PlayingMontage;
```

### CurrentTask


<!-- auto-summary:fields:CurrentTask -->

> **Summary.** Reference to the current task object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UGameplayTask* CurrentTask;
```
