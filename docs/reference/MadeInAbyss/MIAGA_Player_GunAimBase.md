# UMIAGA_Player_GunAimBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared ga player gun aim behavior and data; extends ga player aim base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_GunAimBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_GunAimBase : public UMIAGA_Player_AimBase
```

## Inheritance and interfaces

- [UMIAGA_Player_AimBase](MIAGA_Player_AimBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnTick](#fn-ontick) | callable |
| [OnPlayMontageCompleted](#fn-onplaymontagecompleted) | callable |
| [GetAimSpeed](#fn-getaimspeed) | pure |

<a id="fn-ontick"></a>
### OnTick


<!-- auto-summary:methods:OnTick -->

> **Summary.** Dispatches eight ballistic substeps, aim adjustment, prediction and spread.

```cpp
UFUNCTION(BlueprintCallable)
void OnTick(float deltaTime);
```

**Target:** a live `UMIAGA_Player_GunAimBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onplaymontagecompleted"></a>
### OnPlayMontageCompleted


<!-- auto-summary:methods:OnPlayMontageCompleted -->

> **Summary.** Removes the attacked tag once.

```cpp
UFUNCTION(BlueprintCallable)
void OnPlayMontageCompleted();
```

**Target:** a live `UMIAGA_Player_GunAimBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getaimspeed"></a>
### GetAimSpeed


<!-- auto-summary:methods:GetAimSpeed -->

> **Summary.** Returns aim speed.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetAimSpeed() const;
```

**Target:** a live `UMIAGA_Player_GunAimBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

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

### AimStartTag


<!-- auto-summary:fields:AimStartTag -->

> **Summary.** Gameplay tag for aim start tag.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayTag AimStartTag;
```

### AimEndTag


<!-- auto-summary:fields:AimEndTag -->

> **Summary.** Gameplay tag for aim end tag.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayTag AimEndTag;
```

### ReloadTag


<!-- auto-summary:fields:ReloadTag -->

> **Summary.** Gameplay tag for reload tag.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayTag ReloadTag;
```

### PlayMontage


<!-- auto-summary:fields:PlayMontage -->

> **Summary.** Reference to the play montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* PlayMontage;
```
