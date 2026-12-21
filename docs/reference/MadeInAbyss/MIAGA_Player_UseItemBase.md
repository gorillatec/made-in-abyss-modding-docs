# UMIAGA_Player_UseItemBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 44 · C++ access: `public` · callable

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

Header line 48 · C++ access: `protected` · callable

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

Header line 51 · C++ access: `protected` · callable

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

Header line 16 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAUseItemInfoSet* InfoSet;
```

Connected types: [UMIAUseItemInfoSet](MIAUseItemInfoSet.md).

### EffectInfoLife

Header line 19 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAUseItemEffectInfo EffectInfoLife;
```

Connected types: [FMIAUseItemEffectInfo](MIAUseItemEffectInfo.md).

### EffectInfoStamina

Header line 22 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAUseItemEffectInfo EffectInfoStamina;
```

Connected types: [FMIAUseItemEffectInfo](MIAUseItemEffectInfo.md).

### EffectInfoSatiety

Header line 25 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAUseItemEffectInfo EffectInfoSatiety;
```

Connected types: [FMIAUseItemEffectInfo](MIAUseItemEffectInfo.md).

### EffectInfoDetrimentalEffect

Header line 28 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAUseItemEffectInfo EffectInfoDetrimentalEffect;
```

Connected types: [FMIAUseItemEffectInfo](MIAUseItemEffectInfo.md).

### PostEffectDelayTime

Header line 31 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float PostEffectDelayTime;
```

### PlayMontage

Header line 34 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* PlayMontage;
```

### PostEffectComps

Header line 38 · C++ `protected` · read/write in Blueprint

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
