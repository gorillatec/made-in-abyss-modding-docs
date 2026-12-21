# UMIAGA_Player_UseItemBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared ga player use item behavior and data; extends ga player base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_UseItemBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_UseItemBase : public UMIAGA_PlayerBase
```

## Inheritance and interfaces

- [UMIAGA_PlayerBase](MIAGA_PlayerBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnStateEnded](#fn-onstateended) | callable |
| [OnPlayMontageFailed](#fn-onplaymontagefailed) | callable |
| [OnPlayMontageCompleted](#fn-onplaymontagecompleted) | callable |

<a id="fn-onstateended"></a>
### OnStateEnded


<!-- auto-summary:methods:OnStateEnded -->

> **Summary.** Handles the state ended event.

```cpp
UFUNCTION(BlueprintCallable)
void OnStateEnded(FGameplayTagContainer Tags, FGameplayTagContainer removedTags);
```

**Target:** a live `UMIAGA_Player_UseItemBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tags` | Input | `FGameplayTagContainer` | — |
| `removedTags` | Input | `FGameplayTagContainer` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onplaymontagefailed"></a>
### OnPlayMontageFailed


<!-- auto-summary:methods:OnPlayMontageFailed -->

> **Summary.** Handles the play montage failed event.

```cpp
UFUNCTION(BlueprintCallable)
void OnPlayMontageFailed();
```

**Target:** a live `UMIAGA_Player_UseItemBase` instance or a derived instance. Drag from that typed object reference to find the node.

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

**Target:** a live `UMIAGA_Player_UseItemBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### InfoSet


<!-- auto-summary:fields:InfoSet -->

> **Summary.** Reference to the information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAUseItemInfoSet* InfoSet;
```

Connected types: [UMIAUseItemInfoSet](MIAUseItemInfoSet.md).

### EffectInfoLife


<!-- auto-summary:fields:EffectInfoLife -->

> **Summary.** Stored effect information life value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAUseItemEffectInfo EffectInfoLife;
```

Connected types: [FMIAUseItemEffectInfo](MIAUseItemEffectInfo.md).

### EffectInfoStamina


<!-- auto-summary:fields:EffectInfoStamina -->

> **Summary.** Stored effect information stamina value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAUseItemEffectInfo EffectInfoStamina;
```

Connected types: [FMIAUseItemEffectInfo](MIAUseItemEffectInfo.md).

### EffectInfoSatiety


<!-- auto-summary:fields:EffectInfoSatiety -->

> **Summary.** Stored effect information satiety value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAUseItemEffectInfo EffectInfoSatiety;
```

Connected types: [FMIAUseItemEffectInfo](MIAUseItemEffectInfo.md).

### EffectInfoDetrimentalEffect


<!-- auto-summary:fields:EffectInfoDetrimentalEffect -->

> **Summary.** Stored effect information detrimental effect value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAUseItemEffectInfo EffectInfoDetrimentalEffect;
```

Connected types: [FMIAUseItemEffectInfo](MIAUseItemEffectInfo.md).

### PostEffectDelayTime


<!-- auto-summary:fields:PostEffectDelayTime -->

> **Summary.** Timing value for post effect delay time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float PostEffectDelayTime;
```

### PlayMontage


<!-- auto-summary:fields:PlayMontage -->

> **Summary.** Reference to the play montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* PlayMontage;
```

### PostEffectComps


<!-- auto-summary:fields:PostEffectComps -->

> **Summary.** Collection of post effect comps values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
TArray<UMIAGAPostEffectComponent*> PostEffectComps;
```

Connected types: [UMIAGAPostEffectComponent](MIAGAPostEffectComponent.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGA_Player_EatBase](MIAGA_Player_EatBase.md) | inherits | parent / interface |
| [UMIAGA_Player_ReactiveHeal](MIAGA_Player_ReactiveHeal.md) | inherits | parent / interface |
| [UMIAGA_Player_TakePill](MIAGA_Player_TakePill.md) | inherits | parent / interface |
| [UMIAGA_Player_UseBandage](MIAGA_Player_UseBandage.md) | inherits | parent / interface |
| [UMIAGA_Player_UseBulletinShip](MIAGA_Player_UseBulletinShip.md) | inherits | parent / interface |
| [UMIAGA_Player_UseItemWithReuseTimeBase](MIAGA_Player_UseItemWithReuseTimeBase.md) | inherits | parent / interface |
