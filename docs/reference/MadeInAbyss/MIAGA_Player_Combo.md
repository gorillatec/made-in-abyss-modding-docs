# UMIAGA_Player_Combo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for ga player combo.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_Combo">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_Combo : public UMIAGA_Player_AttackBase
```

## Inheritance and interfaces

- [UMIAGA_Player_AttackBase](MIAGA_Player_AttackBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnWeaponBroken](#fn-onweaponbroken) | callable |
| [OnTick](#fn-ontick) | callable |
| [OnPlayMontageInterrupted](#fn-onplaymontageinterrupted) | callable |
| [OnPlayMontageFailed](#fn-onplaymontagefailed) | callable |
| [OnPlayMontageCompleted](#fn-onplaymontagecompleted) | callable |
| [OnPlayMontageBlendOut](#fn-onplaymontageblendout) | callable |

<a id="fn-onweaponbroken"></a>
### OnWeaponBroken


<!-- auto-summary:methods:OnWeaponBroken -->

> **Summary.** Handles the weapon broken event.

```cpp
UFUNCTION(BlueprintCallable)
void OnWeaponBroken();
```

**Target:** a live `UMIAGA_Player_Combo` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ontick"></a>
### OnTick


<!-- auto-summary:methods:OnTick -->

> **Summary.** Handles the tick event.

```cpp
UFUNCTION(BlueprintCallable)
void OnTick(float deltaTime);
```

**Target:** a live `UMIAGA_Player_Combo` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onplaymontageinterrupted"></a>
### OnPlayMontageInterrupted


<!-- auto-summary:methods:OnPlayMontageInterrupted -->

> **Summary.** Handles the play montage interrupted event.

```cpp
UFUNCTION(BlueprintCallable)
void OnPlayMontageInterrupted();
```

**Target:** a live `UMIAGA_Player_Combo` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onplaymontagefailed"></a>
### OnPlayMontageFailed


<!-- auto-summary:methods:OnPlayMontageFailed -->

> **Summary.** Handles the play montage failed event.

```cpp
UFUNCTION(BlueprintCallable)
void OnPlayMontageFailed();
```

**Target:** a live `UMIAGA_Player_Combo` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onplaymontagecompleted"></a>
### OnPlayMontageCompleted


<!-- auto-summary:methods:OnPlayMontageCompleted -->

> **Summary.** Handles the play montage completed event.

```cpp
UFUNCTION(BlueprintCallable)
void OnPlayMontageCompleted();
```

**Target:** a live `UMIAGA_Player_Combo` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onplaymontageblendout"></a>
### OnPlayMontageBlendOut


<!-- auto-summary:methods:OnPlayMontageBlendOut -->

> **Summary.** Handles the play montage blend out event.

```cpp
UFUNCTION(BlueprintCallable)
void OnPlayMontageBlendOut();
```

**Target:** a live `UMIAGA_Player_Combo` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### AttackParam


<!-- auto-summary:fields:AttackParam -->

> **Summary.** Stored attack param value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerAttackParam AttackParam;
```

Connected types: [FMIASeekerAttackParam](MIASeekerAttackParam.md).

### ChargeInfo


<!-- auto-summary:fields:ChargeInfo -->

> **Summary.** Stored charge information value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayerForwardChargeInfo ChargeInfo;
```

Connected types: [FMIAPlayerForwardChargeInfo](MIAPlayerForwardChargeInfo.md).

### TargetRotation


<!-- auto-summary:fields:TargetRotation -->

> **Summary.** Spatial value for target rotation.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator TargetRotation;
```

### PlayMontage


<!-- auto-summary:fields:PlayMontage -->

> **Summary.** Reference to the play montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* PlayMontage;
```

### bEndForwardCharge


<!-- auto-summary:fields:bEndForwardCharge -->

> **Summary.** Boolean flag for end forward charge.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bEndForwardCharge;
```

### StartSectionName


<!-- auto-summary:fields:StartSectionName -->

> **Summary.** Stored start section name value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName StartSectionName;
```

### bAcceptingCombo


<!-- auto-summary:fields:bAcceptingCombo -->

> **Summary.** Boolean flag for accepting combo.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bAcceptingCombo;
```

### ForwardChargeGoalTolerance


<!-- auto-summary:fields:ForwardChargeGoalTolerance -->

> **Summary.** Numeric value for forward charge goal tolerance.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ForwardChargeGoalTolerance;
```
