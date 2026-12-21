# AMIAHoldingItem_MeleeWeaponBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAHoldingItem_MeleeWeaponBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAHoldingItem_MeleeWeaponBase : public AMIAHoldingItemBase
```

## Inheritance and interfaces

- [AMIAHoldingItemBase](MIAHoldingItemBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnComboStart](#fn-oncombostart) | callable |
| [OnComboMotionPlayStart](#fn-oncombomotionplaystart) | callable |
| [OnComboMotionPlayEnd](#fn-oncombomotionplayend) | callable |
| [OnComboEnd](#fn-oncomboend) | callable |
| [IsInvincible](#fn-isinvincible) | pure |
| [BP_OnHit](#fn-bp_onhit) | Blueprint implementation event; callable |
| [BP_OnEndAttack](#fn-bp_onendattack) | Blueprint implementation event; callable |
| [BP_OnComboStart](#fn-bp_oncombostart) | Blueprint implementation event; callable |
| [BP_OnComboMotionPlayStart](#fn-bp_oncombomotionplaystart) | Blueprint implementation event; callable |
| [BP_OnComboMotionPlayEnd](#fn-bp_oncombomotionplayend) | Blueprint implementation event; callable |
| [BP_OnComboEnd](#fn-bp_oncomboend) | Blueprint implementation event; callable |
| [BP_OnBeginAttack](#fn-bp_onbeginattack) | Blueprint implementation event; callable |

<a id="fn-oncombostart"></a>
### OnComboStart

Header line 46 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnComboStart(EMIAComboAttackType atkType);
```

**Target:** a live `AMIAHoldingItem_MeleeWeaponBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `atkType` | Input | `EMIAComboAttackType` | [EMIAComboAttackType](EMIAComboAttackType.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-oncombomotionplaystart"></a>
### OnComboMotionPlayStart

Header line 49 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnComboMotionPlayStart();
```

**Target:** a live `AMIAHoldingItem_MeleeWeaponBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-oncombomotionplayend"></a>
### OnComboMotionPlayEnd

Header line 52 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnComboMotionPlayEnd();
```

**Target:** a live `AMIAHoldingItem_MeleeWeaponBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-oncomboend"></a>
### OnComboEnd

Header line 55 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnComboEnd();
```

**Target:** a live `AMIAHoldingItem_MeleeWeaponBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isinvincible"></a>
### IsInvincible

Header line 58 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsInvincible(AActor* Target) const;
```

**Target:** a live `AMIAHoldingItem_MeleeWeaponBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Target` | Input | `AActor*` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onhit"></a>
### BP_OnHit

Header line 61 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnHit(AActor* inDamagedActor, const FGameplayTag& inAttackTag, const FHitResult& inHitResult, const FAttackResult& inAttackResult);
```

**Target:** a live `AMIAHoldingItem_MeleeWeaponBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `inDamagedActor` | Input | `AActor*` | — |
| `inAttackTag` | Input | `const FGameplayTag&` | — |
| `inHitResult` | Input | `const FHitResult&` | — |
| `inAttackResult` | Input | `const FAttackResult&` | [FAttackResult](AttackResult.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onendattack"></a>
### BP_OnEndAttack

Header line 64 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnEndAttack();
```

**Target:** a live `AMIAHoldingItem_MeleeWeaponBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_oncombostart"></a>
### BP_OnComboStart

Header line 67 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnComboStart(EMIAComboAttackType atkType);
```

**Target:** a live `AMIAHoldingItem_MeleeWeaponBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `atkType` | Input | `EMIAComboAttackType` | [EMIAComboAttackType](EMIAComboAttackType.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_oncombomotionplaystart"></a>
### BP_OnComboMotionPlayStart

Header line 70 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnComboMotionPlayStart();
```

**Target:** a live `AMIAHoldingItem_MeleeWeaponBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_oncombomotionplayend"></a>
### BP_OnComboMotionPlayEnd

Header line 73 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnComboMotionPlayEnd();
```

**Target:** a live `AMIAHoldingItem_MeleeWeaponBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_oncomboend"></a>
### BP_OnComboEnd

Header line 76 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnComboEnd();
```

**Target:** a live `AMIAHoldingItem_MeleeWeaponBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onbeginattack"></a>
### BP_OnBeginAttack

Header line 79 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnBeginAttack();
```

**Target:** a live `AMIAHoldingItem_MeleeWeaponBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### HitParticleTemplate

Header line 18 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UParticleSystem* HitParticleTemplate;
```

### CriticalHitParticleTemplate

Header line 21 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UParticleSystem* CriticalHitParticleTemplate;
```

### BlockedParticleTemplate

Header line 24 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UParticleSystem* BlockedParticleTemplate;
```

### bIsAttacking

Header line 27 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsAttacking;
```

### AttackTag

Header line 30 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayTag AttackTag;
```

### AttackNotifyId

Header line 33 · C++ `public` · no Blueprint read/write flag

```cpp
UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
int64 AttackNotifyId;
```

### BoundingSphereComponent

Header line 36 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USphereComponent* BoundingSphereComponent;
```

### HitActorHistory

Header line 40 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<AActor*, FGameplayTag> HitActorHistory;
```
