# AMIASeekerBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared seeker behavior and data; extends seeker non-player character base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASeekerBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIASeekerBase : public AMIASeekerNPCBase, public IMIAHoldingItemInterface, public IMIASeekerInterface
```

## Inheritance and interfaces

- [AMIASeekerNPCBase](MIASeekerNPCBase.md)
- [IMIAHoldingItemInterface](MIAHoldingItemInterface.md)
- [IMIASeekerInterface](MIASeekerInterface.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [UpdateJumpStatus](#fn-updatejumpstatus) | callable |
| [UpdateFallDamageType](#fn-updatefalldamagetype) | callable |
| [StopLayeredBlendMontage](#fn-stoplayeredblendmontage) | callable |
| [SetFallDamageType](#fn-setfalldamagetype) | callable |
| [SetCurrentDamageReactType](#fn-setcurrentdamagereacttype) | callable |
| [RemoveGameplayTagWithNotifyToAnimBP](#fn-removegameplaytagwithnotifytoanimbp) | callable |
| [OnStateAiming_Start](#fn-onstateaiming_start) | callable |
| [OnStateAiming_End](#fn-onstateaiming_end) | callable |
| [OnJumpStart](#fn-onjumpstart) | callable |
| [OnJumpEnd](#fn-onjumpend) | callable |
| [OnComboStart](#fn-oncombostart) | callable |
| [OnComboMotionPlayStart](#fn-oncombomotionplaystart) | callable |
| [OnComboMotionPlayEnd](#fn-oncombomotionplayend) | callable |
| [OnComboEnd](#fn-oncomboend) | callable |
| [OnChangedWeight](#fn-onchangedweight) | callable |
| [IsValidCurrentCombo](#fn-isvalidcurrentcombo) | pure |
| [IsOnFloor](#fn-isonfloor) | pure |
| [IsNearDeath](#fn-isneardeath) | pure |
| [IsExistNextCombo](#fn-isexistnextcombo) | pure |
| [IsCurrentComboHit](#fn-iscurrentcombohit) | pure |
| [IsComboEnd](#fn-iscomboend) | pure |
| [GetNextMeleeAttackParam](#fn-getnextmeleeattackparam) | callable |
| [GetLoadedLayeredBlend_Implementation](#fn-getloadedlayeredblend_implementation) | callable |
| [GetEvadeMontage](#fn-getevademontage) | pure |
| [GetDyingAndDeathMontage](#fn-getdyinganddeathmontage) | pure |
| [GetCurrentMeleeAttackInfo](#fn-getcurrentmeleeattackinfo) | pure |
| [GetCurrentLockOnMoveStatus](#fn-getcurrentlockonmovestatus) | pure |
| [GetCurrentLoadedLayeredBlend_Implementation](#fn-getcurrentloadedlayeredblend_implementation) | callable |
| [GetCurrentJumpMontage](#fn-getcurrentjumpmontage) | callable |
| [GetCurrentHoldingItemTag](#fn-getcurrentholdingitemtag) | pure |
| [GetCurrentHoldingItemProjectileInfo](#fn-getcurrentholdingitemprojectileinfo) | pure |
| [GetCurrentHoldingItemId](#fn-getcurrentholdingitemid) | pure |
| [GetCurrentDamageReactType](#fn-getcurrentdamagereacttype) | pure |
| [GetCurrentDamageReactMontage](#fn-getcurrentdamagereactmontage) | pure |
| [GetCurrentComboNum](#fn-getcurrentcombonum) | pure |
| [GetCurrentComboMontage](#fn-getcurrentcombomontage) | pure |
| [GetCurrentComboIndex](#fn-getcurrentcomboindex) | pure |
| [GetCurrentComboAttackType](#fn-getcurrentcomboattacktype) | pure |
| [GetCurrentChargeAttackMontage](#fn-getcurrentchargeattackmontage) | pure |
| [EnableLayer](#fn-enablelayer) | callable |
| [Dispatch_OnAttacked](#fn-dispatch_onattacked) | callable |
| [DisableLayer](#fn-disablelayer) | callable |
| [BP_OnPostTakeDamage](#fn-bp_onposttakedamage) | Blueprint implementation event; callable |
| [BP_OnNearDeathStart](#fn-bp_onneardeathstart) | Blueprint implementation event; callable |
| [BP_OnNearDeathEnd](#fn-bp_onneardeathend) | Blueprint implementation event; callable |
| [BP_OnDied](#fn-bp_ondied) | Blueprint implementation event; callable |
| [BP_OnDead](#fn-bp_ondead) | Blueprint implementation event; callable |
| [BP_OnBleedStart](#fn-bp_onbleedstart) | Blueprint implementation event; callable |
| [BP_OnBleedEnd](#fn-bp_onbleedend) | Blueprint implementation event; callable |
| [BP_GetCauseOfDeath](#fn-bp_getcauseofdeath) | pure |
| [AddGameplayTagWithNotifyToAnimBP](#fn-addgameplaytagwithnotifytoanimbp) | callable |

<a id="fn-updatejumpstatus"></a>
### UpdateJumpStatus


<!-- auto-summary:methods:UpdateJumpStatus -->

> **Summary.** Selects the jump animation from the active loadout and player input state.

```cpp
UFUNCTION(BlueprintCallable)
void UpdateJumpStatus();
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-updatefalldamagetype"></a>
### UpdateFallDamageType


<!-- auto-summary:methods:UpdateFallDamageType -->

> **Summary.** Updates fall damage type from current game state.

```cpp
UFUNCTION(BlueprintCallable)
void UpdateFallDamageType();
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-stoplayeredblendmontage"></a>
### StopLayeredBlendMontage


<!-- auto-summary:methods:StopLayeredBlendMontage -->

> **Summary.** Dispatches the requested layer without changing its enable state.

```cpp
UFUNCTION(BlueprintCallable)
void StopLayeredBlendMontage(EMIASeekerLayeredBlendType BlendType);
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `BlendType` | Input | `EMIASeekerLayeredBlendType` | [EMIASeekerLayeredBlendType](EMIASeekerLayeredBlendType.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setfalldamagetype"></a>
### SetFallDamageType


<!-- auto-summary:methods:SetFallDamageType -->

> **Summary.** Sets or updates fall damage type.

```cpp
UFUNCTION(BlueprintCallable)
void SetFallDamageType(EMIASeekerFallDamageType Type);
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Type` | Input | `EMIASeekerFallDamageType` | [EMIASeekerFallDamageType](EMIASeekerFallDamageType.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setcurrentdamagereacttype"></a>
### SetCurrentDamageReactType


<!-- auto-summary:methods:SetCurrentDamageReactType -->

> **Summary.** Sets or updates current damage react type.

```cpp
UFUNCTION(BlueprintCallable)
void SetCurrentDamageReactType(EMIADamageReactType Type);
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Type` | Input | `EMIADamageReactType` | [EMIADamageReactType](EMIADamageReactType.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-removegameplaytagwithnotifytoanimbp"></a>
### RemoveGameplayTagWithNotifyToAnimBP


<!-- auto-summary:methods:RemoveGameplayTagWithNotifyToAnimBP -->

> **Summary.** Returns false if absent, otherwise broadcasts post-remove state.

```cpp
UFUNCTION(BlueprintCallable)
bool RemoveGameplayTagWithNotifyToAnimBP(FGameplayTag Tag);
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tag` | Input | `FGameplayTag` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onstateaiming_start"></a>
### OnStateAiming_Start


<!-- auto-summary:methods:OnStateAiming_Start -->

> **Summary.** Pushes the matching loadout and sends a non-null aim offset.

```cpp
UFUNCTION(BlueprintCallable)
void OnStateAiming_Start();
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onstateaiming_end"></a>
### OnStateAiming_End


<!-- auto-summary:methods:OnStateAiming_End -->

> **Summary.** Removes the earliest matching owner, then reapplies the last non-null offset.

```cpp
UFUNCTION(BlueprintCallable)
void OnStateAiming_End();
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onjumpstart"></a>
### OnJumpStart


<!-- auto-summary:methods:OnJumpStart -->

> **Summary.** Handles the jump start event.

```cpp
UFUNCTION(BlueprintCallable)
void OnJumpStart();
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onjumpend"></a>
### OnJumpEnd


<!-- auto-summary:methods:OnJumpEnd -->

> **Summary.** Handles the jump end event.

```cpp
UFUNCTION(BlueprintCallable)
void OnJumpEnd();
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-oncombostart"></a>
### OnComboStart


<!-- auto-summary:methods:OnComboStart -->

> **Summary.** Handles the corresponding event.

```cpp
UFUNCTION(BlueprintCallable)
void OnComboStart(EMIAComboAttackType attackType);
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `attackType` | Input | `EMIAComboAttackType` | [EMIAComboAttackType](EMIAComboAttackType.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-oncombomotionplaystart"></a>
### OnComboMotionPlayStart


<!-- auto-summary:methods:OnComboMotionPlayStart -->

> **Summary.** Handles the combo motion play start event.

```cpp
UFUNCTION(BlueprintCallable)
void OnComboMotionPlayStart();
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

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

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-oncomboend"></a>
### OnComboEnd


<!-- auto-summary:methods:OnComboEnd -->

> **Summary.** Clears combo attack state and hit index, then optionally restores foot IK.

```cpp
UFUNCTION(BlueprintCallable)
void OnComboEnd(bool bEnableFootIK);
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bEnableFootIK` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onchangedweight"></a>
### OnChangedWeight


<!-- auto-summary:methods:OnChangedWeight -->

> **Summary.** Handles the changed weight event.

```cpp
UFUNCTION(BlueprintCallable)
void OnChangedWeight();
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isvalidcurrentcombo"></a>
### IsValidCurrentCombo


<!-- auto-summary:methods:IsValidCurrentCombo -->

> **Summary.** Reports whether the seeker has an active attack-combo record.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsValidCurrentCombo() const;
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isonfloor"></a>
### IsOnFloor


<!-- auto-summary:methods:IsOnFloor -->

> **Summary.** Fresh floor query at actor location.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsOnFloor() const;
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isneardeath"></a>
### IsNearDeath


<!-- auto-summary:methods:IsNearDeath -->

> **Summary.** Inclusive health threshold.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsNearDeath() const;
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isexistnextcombo"></a>
### IsExistNextCombo


<!-- auto-summary:methods:IsExistNextCombo -->

> **Summary.** Reports whether exist next combo is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsExistNextCombo() const;
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-iscurrentcombohit"></a>
### IsCurrentComboHit


<!-- auto-summary:methods:IsCurrentComboHit -->

> **Summary.** Reports whether current combo hit is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsCurrentComboHit() const;
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-iscomboend"></a>
### IsComboEnd


<!-- auto-summary:methods:IsComboEnd -->

> **Summary.** Reports whether combo end is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsComboEnd() const;
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getnextmeleeattackparam"></a>
### GetNextMeleeAttackParam


<!-- auto-summary:methods:GetNextMeleeAttackParam -->

> **Summary.** Returns the requested value.

```cpp
UFUNCTION(BlueprintCallable)
FMIASeekerAttackParam GetNextMeleeAttackParam();
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FMIASeekerAttackParam` | [FMIASeekerAttackParam](MIASeekerAttackParam.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getloadedlayeredblend_implementation"></a>
### GetLoadedLayeredBlend_Implementation


<!-- auto-summary:methods:GetLoadedLayeredBlend_Implementation -->

> **Summary.** Returns loaded layered blend implementation data or state.

```cpp
UFUNCTION(BlueprintCallable)
FMIASeekerLoadedLayeredBlend GetLoadedLayeredBlend_Implementation(const FGameplayTag& ItemTag);
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemTag` | Input | `const FGameplayTag&` | — |
| Return value | Output | `FMIASeekerLoadedLayeredBlend` | [FMIASeekerLoadedLayeredBlend](MIASeekerLoadedLayeredBlend.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getevademontage"></a>
### GetEvadeMontage


<!-- auto-summary:methods:GetEvadeMontage -->

> **Summary.** Arm injury precedes leg injury.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
UAnimMontage* GetEvadeMontage(EMIAEvadeType evadeType, bool IsInAir) const;
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `evadeType` | Input | `EMIAEvadeType` | [EMIAEvadeType](EMIAEvadeType.md) |
| `IsInAir` | Input | `bool` | — |
| Return value | Output | `UAnimMontage*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getdyinganddeathmontage"></a>
### GetDyingAndDeathMontage


<!-- auto-summary:methods:GetDyingAndDeathMontage -->

> **Summary.** Returns nullptr.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
UAnimMontage* GetDyingAndDeathMontage(EMIASeekerDyingAndDeathType Type) const;
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Type` | Input | `EMIASeekerDyingAndDeathType` | [EMIASeekerDyingAndDeathType](EMIASeekerDyingAndDeathType.md) |
| Return value | Output | `UAnimMontage*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrentmeleeattackinfo"></a>
### GetCurrentMeleeAttackInfo


<!-- auto-summary:methods:GetCurrentMeleeAttackInfo -->

> **Summary.** Returns current melee attack information data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FMIASeekerMeleeAttackInfo GetCurrentMeleeAttackInfo(EMIAComboAttackType firstAttackType) const;
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `firstAttackType` | Input | `EMIAComboAttackType` | [EMIAComboAttackType](EMIAComboAttackType.md) |
| Return value | Output | `FMIASeekerMeleeAttackInfo` | [FMIASeekerMeleeAttackInfo](MIASeekerMeleeAttackInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrentlockonmovestatus"></a>
### GetCurrentLockOnMoveStatus


<!-- auto-summary:methods:GetCurrentLockOnMoveStatus -->

> **Summary.** Returns current lock on move status data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FMIASeekerLockOnMoveStatus GetCurrentLockOnMoveStatus() const;
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FMIASeekerLockOnMoveStatus` | [FMIASeekerLockOnMoveStatus](MIASeekerLockOnMoveStatus.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrentloadedlayeredblend_implementation"></a>
### GetCurrentLoadedLayeredBlend_Implementation


<!-- auto-summary:methods:GetCurrentLoadedLayeredBlend_Implementation -->

> **Summary.** Returns the loaded layered animation blend for the active item tag.

```cpp
UFUNCTION(BlueprintCallable)
FMIASeekerLoadedLayeredBlend GetCurrentLoadedLayeredBlend_Implementation();
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FMIASeekerLoadedLayeredBlend` | [FMIASeekerLoadedLayeredBlend](MIASeekerLoadedLayeredBlend.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrentjumpmontage"></a>
### GetCurrentJumpMontage


<!-- auto-summary:methods:GetCurrentJumpMontage -->

> **Summary.** Normal phases use the cached selection.

```cpp
UFUNCTION(BlueprintCallable)
UAnimMontage* GetCurrentJumpMontage(EMIASeekerJumpStateType jumpStateType);
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `jumpStateType` | Input | `EMIASeekerJumpStateType` | [EMIASeekerJumpStateType](EMIASeekerJumpStateType.md) |
| Return value | Output | `UAnimMontage*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrentholdingitemtag"></a>
### GetCurrentHoldingItemTag


<!-- auto-summary:methods:GetCurrentHoldingItemTag -->

> **Summary.** Returns current holding item tag.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FGameplayTag GetCurrentHoldingItemTag() const;
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FGameplayTag` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrentholdingitemprojectileinfo"></a>
### GetCurrentHoldingItemProjectileInfo


<!-- auto-summary:methods:GetCurrentHoldingItemProjectileInfo -->

> **Summary.** Uses the SDK equipped row to supply the native held-item interface result.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FMIAHoldingItemProjectileInfo GetCurrentHoldingItemProjectileInfo() const;
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FMIAHoldingItemProjectileInfo` | [FMIAHoldingItemProjectileInfo](MIAHoldingItemProjectileInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrentholdingitemid"></a>
### GetCurrentHoldingItemId


<!-- auto-summary:methods:GetCurrentHoldingItemId -->

> **Summary.** Returns the item ID selected by the holding-item interface.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetCurrentHoldingItemId() const;
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrentdamagereacttype"></a>
### GetCurrentDamageReactType


<!-- auto-summary:methods:GetCurrentDamageReactType -->

> **Summary.** Returns damage react type.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
EMIADamageReactType GetCurrentDamageReactType() const;
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `EMIADamageReactType` | [EMIADamageReactType](EMIADamageReactType.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrentdamagereactmontage"></a>
### GetCurrentDamageReactMontage


<!-- auto-summary:methods:GetCurrentDamageReactMontage -->

> **Summary.** Returns nullptr.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
UAnimMontage* GetCurrentDamageReactMontage() const;
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `UAnimMontage*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrentcombonum"></a>
### GetCurrentComboNum


<!-- auto-summary:methods:GetCurrentComboNum -->

> **Summary.** Returns current combo num data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetCurrentComboNum() const;
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrentcombomontage"></a>
### GetCurrentComboMontage


<!-- auto-summary:methods:GetCurrentComboMontage -->

> **Summary.** Exact item tag.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
UAnimMontage* GetCurrentComboMontage(FGameplayTag AttackTag) const;
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `AttackTag` | Input | `FGameplayTag` | — |
| Return value | Output | `UAnimMontage*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrentcomboindex"></a>
### GetCurrentComboIndex


<!-- auto-summary:methods:GetCurrentComboIndex -->

> **Summary.** Returns current combo index data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetCurrentComboIndex() const;
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrentcomboattacktype"></a>
### GetCurrentComboAttackType


<!-- auto-summary:methods:GetCurrentComboAttackType -->

> **Summary.** Returns current combo attack type data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
EMIAComboAttackType GetCurrentComboAttackType() const;
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `EMIAComboAttackType` | [EMIAComboAttackType](EMIAComboAttackType.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrentchargeattackmontage"></a>
### GetCurrentChargeAttackMontage


<!-- auto-summary:methods:GetCurrentChargeAttackMontage -->

> **Summary.** Direct item tag lookup without parent fallback.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
UAnimMontage* GetCurrentChargeAttackMontage(bool inbFullCharged) const;
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `inbFullCharged` | Input | `bool` | — |
| Return value | Output | `UAnimMontage*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-enablelayer"></a>
### EnableLayer


<!-- auto-summary:methods:EnableLayer -->

> **Summary.** Dispatches through the seeker animation interface after a runtime interface check.

```cpp
UFUNCTION(BlueprintCallable)
void EnableLayer(EMIASeekerLayeredBlendType BlendType, bool bEnable);
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `BlendType` | Input | `EMIASeekerLayeredBlendType` | [EMIASeekerLayeredBlendType](EMIASeekerLayeredBlendType.md) |
| `bEnable` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-dispatch_onattacked"></a>
### Dispatch_OnAttacked


<!-- auto-summary:methods:Dispatch_OnAttacked -->

> **Summary.** Handles dispatch on attacked.

```cpp
UFUNCTION(BlueprintCallable)
void Dispatch_OnAttacked();
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-disablelayer"></a>
### DisableLayer


<!-- auto-summary:methods:DisableLayer -->

> **Summary.** Disables layer behavior.

```cpp
UFUNCTION(BlueprintCallable)
void DisableLayer(EMIASeekerLayeredBlendType BlendType, bool bDisable);
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `BlendType` | Input | `EMIASeekerLayeredBlendType` | [EMIASeekerLayeredBlendType](EMIASeekerLayeredBlendType.md) |
| `bDisable` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onposttakedamage"></a>
### BP_OnPostTakeDamage


<!-- auto-summary:methods:BP_OnPostTakeDamage -->

> **Summary.** Performs Blueprint on post take damage using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnPostTakeDamage(float Damage, FVector HitLocation, UPrimitiveComponent* FHitComponent, const UMIADamageTypeBase* DamageType, AActor* DamageCauser, EMIADamageReactType reactType);
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Damage` | Input | `float` | — |
| `HitLocation` | Input | `FVector` | — |
| `FHitComponent` | Input | `UPrimitiveComponent*` | — |
| `DamageType` | Input | `const UMIADamageTypeBase*` | [UMIADamageTypeBase](MIADamageTypeBase.md) |
| `DamageCauser` | Input | `AActor*` | — |
| `reactType` | Input | `EMIADamageReactType` | [EMIADamageReactType](EMIADamageReactType.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onneardeathstart"></a>
### BP_OnNearDeathStart


<!-- auto-summary:methods:BP_OnNearDeathStart -->

> **Summary.** Performs Blueprint on near death start using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnNearDeathStart(FMIACauseOfDeath causeOfDeath);
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `causeOfDeath` | Input | `FMIACauseOfDeath` | [FMIACauseOfDeath](MIACauseOfDeath.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onneardeathend"></a>
### BP_OnNearDeathEnd


<!-- auto-summary:methods:BP_OnNearDeathEnd -->

> **Summary.** Performs Blueprint on near death end using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnNearDeathEnd();
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_ondied"></a>
### BP_OnDied


<!-- auto-summary:methods:BP_OnDied -->

> **Summary.** Performs Blueprint on died using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnDied();
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_ondead"></a>
### BP_OnDead


<!-- auto-summary:methods:BP_OnDead -->

> **Summary.** Performs Blueprint on dead using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnDead();
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onbleedstart"></a>
### BP_OnBleedStart


<!-- auto-summary:methods:BP_OnBleedStart -->

> **Summary.** Performs Blueprint on bleed start using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnBleedStart();
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onbleedend"></a>
### BP_OnBleedEnd


<!-- auto-summary:methods:BP_OnBleedEnd -->

> **Summary.** Performs Blueprint on bleed end using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnBleedEnd();
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_getcauseofdeath"></a>
### BP_GetCauseOfDeath


<!-- auto-summary:methods:BP_GetCauseOfDeath -->

> **Summary.** Returns the stored death type and related ID.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FMIACauseOfDeath BP_GetCauseOfDeath() const;
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FMIACauseOfDeath` | [FMIACauseOfDeath](MIACauseOfDeath.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addgameplaytagwithnotifytoanimbp"></a>
### AddGameplayTagWithNotifyToAnimBP


<!-- auto-summary:methods:AddGameplayTagWithNotifyToAnimBP -->

> **Summary.** Checks prior ownership and broadcasts post-add state with the changed tag.

```cpp
UFUNCTION(BlueprintCallable)
void AddGameplayTagWithNotifyToAnimBP(FGameplayTag Tag);
```

**Target:** a live `AMIASeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tag` | Input | `FGameplayTag` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### OnStateLockOnStartDelegate


<!-- auto-summary:fields:OnStateLockOnStartDelegate -->

> **Summary.** Callback invoked when state lock on start delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnStateLockOnStartDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnStateLockOnEndDelegate


<!-- auto-summary:fields:OnStateLockOnEndDelegate -->

> **Summary.** Callback invoked when state lock on end delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnStateLockOnEndDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnStateAiming_StartDelegate


<!-- auto-summary:fields:OnStateAiming_StartDelegate -->

> **Summary.** Callback invoked when state aiming start delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnStateAiming_StartDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnStateAiming_EndDelegate


<!-- auto-summary:fields:OnStateAiming_EndDelegate -->

> **Summary.** Callback invoked when state aiming end delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnStateAiming_EndDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnActionAimStart_StartDelegate


<!-- auto-summary:fields:OnActionAimStart_StartDelegate -->

> **Summary.** Callback invoked when action aim start start delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnActionAimStart_StartDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnActionAimStart_EndDelegate


<!-- auto-summary:fields:OnActionAimStart_EndDelegate -->

> **Summary.** Callback invoked when action aim start end delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnActionAimStart_EndDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnActionAimEnd_StartDelegate


<!-- auto-summary:fields:OnActionAimEnd_StartDelegate -->

> **Summary.** Callback invoked when action aim end start delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnActionAimEnd_StartDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnActionAimEnd_EndDelegate


<!-- auto-summary:fields:OnActionAimEnd_EndDelegate -->

> **Summary.** Callback invoked when action aim end end delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnActionAimEnd_EndDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnStateThrowing_StartDelegate


<!-- auto-summary:fields:OnStateThrowing_StartDelegate -->

> **Summary.** Callback invoked when state throwing start delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnStateThrowing_StartDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnStateThrowing_EndDelegate


<!-- auto-summary:fields:OnStateThrowing_EndDelegate -->

> **Summary.** Callback invoked when state throwing end delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnStateThrowing_EndDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnStateClimbing_StartDelegate


<!-- auto-summary:fields:OnStateClimbing_StartDelegate -->

> **Summary.** Callback invoked when state climbing start delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnStateClimbing_StartDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnStateClimbing_EndDelegate


<!-- auto-summary:fields:OnStateClimbing_EndDelegate -->

> **Summary.** Callback invoked when state climbing end delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnStateClimbing_EndDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnComboStartDelegate


<!-- auto-summary:fields:OnComboStartDelegate -->

> **Summary.** Callback invoked when combo start delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerComboStartDelegate OnComboStartDelegate;
```

Connected types: [FMIASeekerComboStartDelegate](MIASeekerComboStartDelegateDelegate.md).

### OnComboEndDelegate


<!-- auto-summary:fields:OnComboEndDelegate -->

> **Summary.** Callback invoked when combo end delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnComboEndDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnComboMotionPlayStartDelegate


<!-- auto-summary:fields:OnComboMotionPlayStartDelegate -->

> **Summary.** Callback invoked when combo motion play start delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnComboMotionPlayStartDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnComboMotionPlayEndDelegate


<!-- auto-summary:fields:OnComboMotionPlayEndDelegate -->

> **Summary.** Callback invoked when combo motion play end delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnComboMotionPlayEndDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnChangeEquippingBackpackDelegate


<!-- auto-summary:fields:OnChangeEquippingBackpackDelegate -->

> **Summary.** Callback invoked when change equipping backpack delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerBoolDelegate OnChangeEquippingBackpackDelegate;
```

Connected types: [FMIASeekerBoolDelegate](MIASeekerBoolDelegateDelegate.md).

### OnPostBeginPlayDelegate


<!-- auto-summary:fields:OnPostBeginPlayDelegate -->

> **Summary.** Callback invoked when post begin play delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnPostBeginPlayDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnAttackedDelegate


<!-- auto-summary:fields:OnAttackedDelegate -->

> **Summary.** Callback invoked when attacked delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnAttackedDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnAilmentChangeStateDelegate


<!-- auto-summary:fields:OnAilmentChangeStateDelegate -->

> **Summary.** Callback invoked when ailment change state delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnAilmentChangeStateDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnUpdatedMaxWalkSpeedDelegate


<!-- auto-summary:fields:OnUpdatedMaxWalkSpeedDelegate -->

> **Summary.** Callback invoked when updated max walk speed delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnUpdatedMaxWalkSpeedDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### DamageReactRateThresholdSmall


<!-- auto-summary:fields:DamageReactRateThresholdSmall -->

> **Summary.** Numeric value for damage react rate threshold small.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DamageReactRateThresholdSmall;
```

### DamageReactRateThresholdMidium


<!-- auto-summary:fields:DamageReactRateThresholdMidium -->

> **Summary.** Numeric value for damage react rate threshold midium.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DamageReactRateThresholdMidium;
```

### DamageKnockbackSmall


<!-- auto-summary:fields:DamageKnockbackSmall -->

> **Summary.** Numeric value for damage knockback small.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DamageKnockbackSmall;
```

### DamageKnockbackMidium


<!-- auto-summary:fields:DamageKnockbackMidium -->

> **Summary.** Numeric value for damage knockback midium.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DamageKnockbackMidium;
```

### DamageKnockbackLarge


<!-- auto-summary:fields:DamageKnockbackLarge -->

> **Summary.** Numeric value for damage knockback large.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DamageKnockbackLarge;
```

### SettingInfoSetPath


<!-- auto-summary:fields:SettingInfoSetPath -->

> **Summary.** Stored setting information set path value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FSoftObjectPath SettingInfoSetPath;
```

### MovementParamSet


<!-- auto-summary:fields:MovementParamSet -->

> **Summary.** Reference to the movement param set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerMovementParamSet* MovementParamSet;
```

Connected types: [UMIASeekerMovementParamSet](MIASeekerMovementParamSet.md).

### MeleeAttackInfoSet


<!-- auto-summary:fields:MeleeAttackInfoSet -->

> **Summary.** Reference to the melee attack information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerMeleeAttackInfoSet* MeleeAttackInfoSet;
```

Connected types: [UMIASeekerMeleeAttackInfoSet](MIASeekerMeleeAttackInfoSet.md).

### MeleeAttackMontageInfoSet


<!-- auto-summary:fields:MeleeAttackMontageInfoSet -->

> **Summary.** Reference to the melee attack montage information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerMeleeAttackMontageInfoSet* MeleeAttackMontageInfoSet;
```

Connected types: [UMIASeekerMeleeAttackMontageInfoSet](MIASeekerMeleeAttackMontageInfoSet.md).

### RangedAttackInfoSet


<!-- auto-summary:fields:RangedAttackInfoSet -->

> **Summary.** Reference to the ranged attack information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerRangedAttackInfoSet* RangedAttackInfoSet;
```

Connected types: [UMIASeekerRangedAttackInfoSet](MIASeekerRangedAttackInfoSet.md).

### ComboInfoSet


<!-- auto-summary:fields:ComboInfoSet -->

> **Summary.** Reference to the combo information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerComboInfoSet* ComboInfoSet;
```

Connected types: [UMIASeekerComboInfoSet](MIASeekerComboInfoSet.md).

### DamageReactInfoSet


<!-- auto-summary:fields:DamageReactInfoSet -->

> **Summary.** Reference to the damage react information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerDamageReactInfoSet* DamageReactInfoSet;
```

Connected types: [UMIASeekerDamageReactInfoSet](MIASeekerDamageReactInfoSet.md).

### DyingAndDeathInfoSet


<!-- auto-summary:fields:DyingAndDeathInfoSet -->

> **Summary.** Reference to the dying and death information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerDyingAndDeathInfoSet* DyingAndDeathInfoSet;
```

Connected types: [UMIASeekerDyingAndDeathInfoSet](MIASeekerDyingAndDeathInfoSet.md).

### EvadeInfoSet


<!-- auto-summary:fields:EvadeInfoSet -->

> **Summary.** Reference to the evade information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerEvadeInfoSet* EvadeInfoSet;
```

Connected types: [UMIASeekerEvadeInfoSet](MIASeekerEvadeInfoSet.md).

### LayeredBlendInfoSet


<!-- auto-summary:fields:LayeredBlendInfoSet -->

> **Summary.** Reference to the layered blend information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerLayeredBlendInfoSet* LayeredBlendInfoSet;
```

Connected types: [UMIASeekerLayeredBlendInfoSet](MIASeekerLayeredBlendInfoSet.md).

### JumpInfoSet


<!-- auto-summary:fields:JumpInfoSet -->

> **Summary.** Reference to the jump information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerJumpInfoSet* JumpInfoSet;
```

Connected types: [UMIASeekerJumpInfoSet](MIASeekerJumpInfoSet.md).

### LockOnInfoSet


<!-- auto-summary:fields:LockOnInfoSet -->

> **Summary.** Reference to the lock on information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerLockOnInfoSet* LockOnInfoSet;
```

Connected types: [UMIASeekerLockOnInfoSet](MIASeekerLockOnInfoSet.md).

### MiddleWaistInfoSet


<!-- auto-summary:fields:MiddleWaistInfoSet -->

> **Summary.** Reference to the middle waist information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerMiddleWaistInfoSet* MiddleWaistInfoSet;
```

Connected types: [UMIASeekerMiddleWaistInfoSet](MIASeekerMiddleWaistInfoSet.md).

### AimAnims


<!-- auto-summary:fields:AimAnims -->

> **Summary.** Lookup table for aim anims.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<FGameplayTag, FMIASeekerAimAnimSet> AimAnims;
```

Connected types: [FMIASeekerAimAnimSet](MIASeekerAimAnimSet.md).

### bFullCharged


<!-- auto-summary:fields:bFullCharged -->

> **Summary.** Boolean flag for full charged.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bFullCharged;
```

### bEquippingBackpack


<!-- auto-summary:fields:bEquippingBackpack -->

> **Summary.** Boolean flag for equipping backpack.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bEquippingBackpack;
```

### HoldingItemManagerComponent


<!-- auto-summary:fields:HoldingItemManagerComponent -->

> **Summary.** Reference to the holding item manager component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAHoldingItemManagerComponent* HoldingItemManagerComponent;
```

Connected types: [UMIAHoldingItemManagerComponent](MIAHoldingItemManagerComponent.md).

### ModularCharacterComponent


<!-- auto-summary:fields:ModularCharacterComponent -->

> **Summary.** Reference to the modular character component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAModularCharacterComponent* ModularCharacterComponent;
```

Connected types: [UMIAModularCharacterComponent](MIAModularCharacterComponent.md).

### FacialManagerComponent


<!-- auto-summary:fields:FacialManagerComponent -->

> **Summary.** Reference to the facial manager component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAFacialManagerComponent* FacialManagerComponent;
```

Connected types: [UMIAFacialManagerComponent](MIAFacialManagerComponent.md).

### WaterSurfaceEffectComponent


<!-- auto-summary:fields:WaterSurfaceEffectComponent -->

> **Summary.** Reference to the water surface effect component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAWaterSurfaceEffectComponent* WaterSurfaceEffectComponent;
```

Connected types: [UMIAWaterSurfaceEffectComponent](MIAWaterSurfaceEffectComponent.md).

### BloodyExpressionComponent


<!-- auto-summary:fields:BloodyExpressionComponent -->

> **Summary.** Reference to the bloody expression component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIABloodyExpressionComponent* BloodyExpressionComponent;
```

Connected types: [UMIABloodyExpressionComponent](MIABloodyExpressionComponent.md).

### USoundVowelComponent


<!-- auto-summary:fields:USoundVowelComponent -->

> **Summary.** Reference to the u sound vowel component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UUSoundVowelComponent* USoundVowelComponent;
```

Connected types: [UUSoundVowelComponent](../USoundPlugin/USoundVowelComponent.md).

### KnockbackLaunchPower


<!-- auto-summary:fields:KnockbackLaunchPower -->

> **Summary.** Numeric value for knockback launch power.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float KnockbackLaunchPower;
```

### bIgnoreKnockback


<!-- auto-summary:fields:bIgnoreKnockback -->

> **Summary.** Boolean flag for ignore knockback.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIgnoreKnockback;
```

### LockOnTarget


<!-- auto-summary:fields:LockOnTarget -->

> **Summary.** Reference to the lock on target object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TWeakObjectPtr<AActor> LockOnTarget;
```

### ComboTarget


<!-- auto-summary:fields:ComboTarget -->

> **Summary.** Reference to the combo target object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TWeakObjectPtr<AActor> ComboTarget;
```

### NearDeathRate


<!-- auto-summary:fields:NearDeathRate -->

> **Summary.** Rate or multiplier for near death rate.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float NearDeathRate;
```

### CurrentFallDamageType


<!-- auto-summary:fields:CurrentFallDamageType -->

> **Summary.** Category or mode used for current fall damage type.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMIASeekerFallDamageType CurrentFallDamageType;
```

Connected types: [EMIASeekerFallDamageType](EMIASeekerFallDamageType.md).

### BindTimeByFootholdTrap


<!-- auto-summary:fields:BindTimeByFootholdTrap -->

> **Summary.** Numeric value for bind time by foothold trap.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float BindTimeByFootholdTrap;
```

### BindTimeBySpidersThreadTrap


<!-- auto-summary:fields:BindTimeBySpidersThreadTrap -->

> **Summary.** Numeric value for bind time by spiders thread trap.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float BindTimeBySpidersThreadTrap;
```

### BloodSplashEffectNumMax


<!-- auto-summary:fields:BloodSplashEffectNumMax -->

> **Summary.** Numeric value for blood splash effect num max.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 BloodSplashEffectNumMax;
```

### NearDeathEffectDurationTime


<!-- auto-summary:fields:NearDeathEffectDurationTime -->

> **Summary.** Timing value for near death effect duration time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float NearDeathEffectDurationTime;
```

### DetrimentalEffectDamageLimitScale


<!-- auto-summary:fields:DetrimentalEffectDamageLimitScale -->

> **Summary.** Rate or multiplier for detrimental effect damage limit scale.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DetrimentalEffectDamageLimitScale;
```

### CurrentComboTarget


<!-- auto-summary:fields:CurrentComboTarget -->

> **Summary.** Reference to the current combo target object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TWeakObjectPtr<AActor> CurrentComboTarget;
```

### SettingInfoSet


<!-- auto-summary:fields:SettingInfoSet -->

> **Summary.** Reference to the setting information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIACompositeSettingInfoSet* SettingInfoSet;
```

Connected types: [UMIACompositeSettingInfoSet](MIACompositeSettingInfoSet.md).

### LoadedLayeredBlendInfo


<!-- auto-summary:fields:LoadedLayeredBlendInfo -->

> **Summary.** Stored loaded layered blend information value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
FMIASeekerLoadedLayeredBlendInfo LoadedLayeredBlendInfo;
```

Connected types: [FMIASeekerLoadedLayeredBlendInfo](MIASeekerLoadedLayeredBlendInfo.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerBase](MIAPlayerBase.md) | inherits | parent / interface |
| [AMIARegRope](MIARegRope.md) | inherits | parent / interface |
| [AMIASupporterBase](MIASupporterBase.md) | inherits | parent / interface |
| [UMIAGA_SeekerBase](MIAGA_SeekerBase.md) | property | `RefSeeker` |
