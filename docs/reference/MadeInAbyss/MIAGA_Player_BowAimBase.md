# UMIAGA_Player_BowAimBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared ga player bow aim behavior and data; extends ga player aim base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_BowAimBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_BowAimBase : public UMIAGA_Player_AimBase
```

## Inheritance and interfaces

- [UMIAGA_Player_AimBase](MIAGA_Player_AimBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnTick](#fn-ontick) | callable |
| [OnPlayReloadMontageCompleted](#fn-onplayreloadmontagecompleted) | callable |
| [OnPlayFireMontageCompleted](#fn-onplayfiremontagecompleted) | callable |

<a id="fn-ontick"></a>
### OnTick


<!-- auto-summary:methods:OnTick -->

> **Summary.** Handles the tick event.

```cpp
UFUNCTION(BlueprintCallable)
void OnTick(float deltaTime);
```

**Target:** a live `UMIAGA_Player_BowAimBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onplayreloadmontagecompleted"></a>
### OnPlayReloadMontageCompleted


<!-- auto-summary:methods:OnPlayReloadMontageCompleted -->

> **Summary.** Handles the play reload montage completed event.

```cpp
UFUNCTION(BlueprintCallable)
void OnPlayReloadMontageCompleted();
```

**Target:** a live `UMIAGA_Player_BowAimBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onplayfiremontagecompleted"></a>
### OnPlayFireMontageCompleted


<!-- auto-summary:methods:OnPlayFireMontageCompleted -->

> **Summary.** Handles the play fire montage completed event.

```cpp
UFUNCTION(BlueprintCallable)
void OnPlayFireMontageCompleted();
```

**Target:** a live `UMIAGA_Player_BowAimBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### FireMontage


<!-- auto-summary:fields:FireMontage -->

> **Summary.** Reference to the fire montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* FireMontage;
```

### ReloadMontage


<!-- auto-summary:fields:ReloadMontage -->

> **Summary.** Reference to the reload montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* ReloadMontage;
```
