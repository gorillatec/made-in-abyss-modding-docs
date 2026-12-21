# UMIAGA_Player_AimOffsetBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared ga player aim offset behavior and data; extends ga player aim base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_AimOffsetBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_AimOffsetBase : public UMIAGA_Player_AimBase
```

## Inheritance and interfaces

- [UMIAGA_Player_AimBase](MIAGA_Player_AimBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnTick](#fn-ontick) | callable |
| [OnPlayMontageCompleted](#fn-onplaymontagecompleted) | callable |
| [OnExpiredWaitTime](#fn-onexpiredwaittime) | callable |
| [OnAimEnd](#fn-onaimend) | callable |

<a id="fn-ontick"></a>
### OnTick


<!-- auto-summary:methods:OnTick -->

> **Summary.** Handles the tick event.

```cpp
UFUNCTION(BlueprintCallable)
void OnTick(float deltaTime);
```

**Target:** a live `UMIAGA_Player_AimOffsetBase` instance or a derived instance. Drag from that typed object reference to find the node.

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

**Target:** a live `UMIAGA_Player_AimOffsetBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onexpiredwaittime"></a>
### OnExpiredWaitTime


<!-- auto-summary:methods:OnExpiredWaitTime -->

> **Summary.** Handles the expired wait time event.

```cpp
UFUNCTION(BlueprintCallable)
void OnExpiredWaitTime();
```

**Target:** a live `UMIAGA_Player_AimOffsetBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onaimend"></a>
### OnAimEnd


<!-- auto-summary:methods:OnAimEnd -->

> **Summary.** Handles the aim end event.

```cpp
UFUNCTION(BlueprintCallable)
void OnAimEnd();
```

**Target:** a live `UMIAGA_Player_AimOffsetBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### AimAnim


<!-- auto-summary:fields:AimAnim -->

> **Summary.** Stored aim anim value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerAimAnimSet AimAnim;
```

Connected types: [FMIASeekerAimAnimSet](MIASeekerAimAnimSet.md).

### FireMontage


<!-- auto-summary:fields:FireMontage -->

> **Summary.** Reference to the fire montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* FireMontage;
```

### AimOffsetRotCC


<!-- auto-summary:fields:AimOffsetRotCC -->

> **Summary.** Rotation value for aim offset rot cc.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator AimOffsetRotCC;
```

### AimOffsetRotCU


<!-- auto-summary:fields:AimOffsetRotCU -->

> **Summary.** Rotation value for aim offset rot cu.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator AimOffsetRotCU;
```

### AimOffsetRotCD


<!-- auto-summary:fields:AimOffsetRotCD -->

> **Summary.** Rotation value for aim offset rot cd.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator AimOffsetRotCD;
```

### AimOffsetRotRC


<!-- auto-summary:fields:AimOffsetRotRC -->

> **Summary.** Rotation value for aim offset rot rc.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator AimOffsetRotRC;
```

### AimOffsetRotLC


<!-- auto-summary:fields:AimOffsetRotLC -->

> **Summary.** Rotation value for aim offset rot lc.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator AimOffsetRotLC;
```

### AimOffsetRotRU


<!-- auto-summary:fields:AimOffsetRotRU -->

> **Summary.** Rotation value for aim offset rot ru.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator AimOffsetRotRU;
```

### AimOffsetRotRD


<!-- auto-summary:fields:AimOffsetRotRD -->

> **Summary.** Rotation value for aim offset rot rd.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator AimOffsetRotRD;
```

### AimOffsetRotLU


<!-- auto-summary:fields:AimOffsetRotLU -->

> **Summary.** Rotation value for aim offset rot lu.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator AimOffsetRotLU;
```

### AimOffsetRotLD


<!-- auto-summary:fields:AimOffsetRotLD -->

> **Summary.** Rotation value for aim offset rot ld.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator AimOffsetRotLD;
```

### LookBackWaitTime


<!-- auto-summary:fields:LookBackWaitTime -->

> **Summary.** Timing value for look back wait time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LookBackWaitTime;
```

### YawScale


<!-- auto-summary:fields:YawScale -->

> **Summary.** Rate or multiplier for yaw scale.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float YawScale;
```

### PitchScale


<!-- auto-summary:fields:PitchScale -->

> **Summary.** Rate or multiplier for pitch scale.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float PitchScale;
```

### LimitYaw


<!-- auto-summary:fields:LimitYaw -->

> **Summary.** Numeric value for limit yaw.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LimitYaw;
```

### PlayMontage


<!-- auto-summary:fields:PlayMontage -->

> **Summary.** Reference to the play montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* PlayMontage;
```

### AimOffsetMin


<!-- auto-summary:fields:AimOffsetMin -->

> **Summary.** Rotation value for aim offset min.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator AimOffsetMin;
```

### AimOffsetMax


<!-- auto-summary:fields:AimOffsetMax -->

> **Summary.** Rotation value for aim offset max.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator AimOffsetMax;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGA_Player_AimOffset_Bow](MIAGA_Player_AimOffset_Bow.md) | inherits | parent / interface |
| [UMIAGA_Player_AimOffset_Handgun](MIAGA_Player_AimOffset_Handgun.md) | inherits | parent / interface |
