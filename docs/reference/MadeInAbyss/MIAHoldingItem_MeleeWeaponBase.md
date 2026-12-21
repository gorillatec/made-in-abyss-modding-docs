# AMIAHoldingItem_MeleeWeaponBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared holding item melee weapon behavior and data; extends holding item base.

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


<!-- auto-summary:methods:OnComboStart -->

> **Summary.** Handles the combo start event.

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


<!-- auto-summary:methods:OnComboMotionPlayStart -->

> **Summary.** Handles the combo motion play start event.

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


<!-- auto-summary:methods:OnComboMotionPlayEnd -->

> **Summary.** Handles the combo motion play end event.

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


<!-- auto-summary:methods:OnComboEnd -->

> **Summary.** Handles the combo end event.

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


<!-- auto-summary:methods:IsInvincible -->

> **Summary.** Checks whether it is invincible.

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


<!-- auto-summary:methods:BP_OnHit -->

> **Summary.** Performs Blueprint on hit using supplied game state.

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


<!-- auto-summary:methods:BP_OnEndAttack -->

> **Summary.** Performs Blueprint on end attack using supplied game state.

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


<!-- auto-summary:methods:BP_OnComboStart -->

> **Summary.** Performs Blueprint on combo start using supplied game state.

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


<!-- auto-summary:methods:BP_OnComboMotionPlayStart -->

> **Summary.** Performs Blueprint on combo motion play start using supplied game state.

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


<!-- auto-summary:methods:BP_OnComboMotionPlayEnd -->

> **Summary.** Performs Blueprint on combo motion play end using supplied game state.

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


<!-- auto-summary:methods:BP_OnComboEnd -->

> **Summary.** Performs Blueprint on combo end using supplied game state.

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


<!-- auto-summary:methods:BP_OnBeginAttack -->

> **Summary.** Performs Blueprint on begin attack using supplied game state.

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


<!-- auto-summary:fields:HitParticleTemplate -->

> **Summary.** Reference to the hit particle template object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UParticleSystem* HitParticleTemplate;
```

### CriticalHitParticleTemplate


<!-- auto-summary:fields:CriticalHitParticleTemplate -->

> **Summary.** Reference to the critical hit particle template object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UParticleSystem* CriticalHitParticleTemplate;
```

### BlockedParticleTemplate


<!-- auto-summary:fields:BlockedParticleTemplate -->

> **Summary.** Reference to the blocked particle template object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UParticleSystem* BlockedParticleTemplate;
```

### bIsAttacking


<!-- auto-summary:fields:bIsAttacking -->

> **Summary.** Indicates whether the object is marked attacking.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsAttacking;
```

### AttackTag


<!-- auto-summary:fields:AttackTag -->

> **Summary.** Gameplay tag for attack tag.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayTag AttackTag;
```

### AttackNotifyId


<!-- auto-summary:fields:AttackNotifyId -->

> **Summary.** Identifier for attack notify.

```cpp
UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
int64 AttackNotifyId;
```

### BoundingSphereComponent


<!-- auto-summary:fields:BoundingSphereComponent -->

> **Summary.** Reference to the bounding sphere component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USphereComponent* BoundingSphereComponent;
```

### HitActorHistory


<!-- auto-summary:fields:HitActorHistory -->

> **Summary.** Lookup table for hit actor history.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<AActor*, FGameplayTag> HitActorHistory;
```
