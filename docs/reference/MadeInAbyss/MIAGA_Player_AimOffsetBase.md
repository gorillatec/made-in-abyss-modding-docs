# UMIAGA_Player_AimOffsetBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 73 · C++ access: `protected` · callable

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

Header line 76 · C++ access: `protected` · callable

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

Header line 80 · C++ access: `private` · callable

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

Header line 83 · C++ access: `private` · callable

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

Header line 14 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerAimAnimSet AimAnim;
```

Connected types: [FMIASeekerAimAnimSet](MIASeekerAimAnimSet.md).

### FireMontage

Header line 17 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* FireMontage;
```

### AimOffsetRotCC

Header line 20 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator AimOffsetRotCC;
```

### AimOffsetRotCU

Header line 23 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator AimOffsetRotCU;
```

### AimOffsetRotCD

Header line 26 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator AimOffsetRotCD;
```

### AimOffsetRotRC

Header line 29 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator AimOffsetRotRC;
```

### AimOffsetRotLC

Header line 32 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator AimOffsetRotLC;
```

### AimOffsetRotRU

Header line 35 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator AimOffsetRotRU;
```

### AimOffsetRotRD

Header line 38 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator AimOffsetRotRD;
```

### AimOffsetRotLU

Header line 41 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator AimOffsetRotLU;
```

### AimOffsetRotLD

Header line 44 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator AimOffsetRotLD;
```

### LookBackWaitTime

Header line 47 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LookBackWaitTime;
```

### YawScale

Header line 50 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float YawScale;
```

### PitchScale

Header line 53 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float PitchScale;
```

### LimitYaw

Header line 56 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LimitYaw;
```

### PlayMontage

Header line 59 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* PlayMontage;
```

### AimOffsetMin

Header line 63 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator AimOffsetMin;
```

### AimOffsetMax

Header line 66 · C++ `private` · read/write in Blueprint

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
