# AMIASeekerBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 245 · C++ access: `public` · callable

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

Header line 248 · C++ access: `public` · callable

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

Header line 251 · C++ access: `public` · callable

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

Header line 254 · C++ access: `public` · callable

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

Header line 257 · C++ access: `public` · callable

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

Header line 260 · C++ access: `public` · callable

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

Header line 263 · C++ access: `public` · callable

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

Header line 266 · C++ access: `public` · callable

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

Header line 269 · C++ access: `public` · callable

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

Header line 272 · C++ access: `public` · callable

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

Header line 275 · C++ access: `public` · callable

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

Header line 278 · C++ access: `public` · callable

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

Header line 281 · C++ access: `public` · callable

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

Header line 284 · C++ access: `public` · callable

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

Header line 287 · C++ access: `public` · callable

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

Header line 290 · C++ access: `public` · pure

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

Header line 293 · C++ access: `public` · pure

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

Header line 296 · C++ access: `public` · pure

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

Header line 299 · C++ access: `public` · pure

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

Header line 302 · C++ access: `public` · pure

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

Header line 305 · C++ access: `public` · pure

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

Header line 308 · C++ access: `public` · callable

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

Header line 311 · C++ access: `public` · callable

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

Header line 314 · C++ access: `public` · pure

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

Header line 317 · C++ access: `public` · pure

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

Header line 320 · C++ access: `public` · pure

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

Header line 323 · C++ access: `public` · pure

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

Header line 326 · C++ access: `public` · callable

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

Header line 329 · C++ access: `public` · callable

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

Header line 332 · C++ access: `public` · pure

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

Header line 335 · C++ access: `public` · pure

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

Header line 338 · C++ access: `public` · pure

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

Header line 341 · C++ access: `public` · pure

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

Header line 344 · C++ access: `public` · pure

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

Header line 347 · C++ access: `public` · pure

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

Header line 350 · C++ access: `public` · pure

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

Header line 353 · C++ access: `public` · pure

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

Header line 356 · C++ access: `public` · pure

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

Header line 359 · C++ access: `public` · pure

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

Header line 362 · C++ access: `public` · callable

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

Header line 365 · C++ access: `public` · callable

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

Header line 368 · C++ access: `public` · callable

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

Header line 371 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 374 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 377 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 380 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 383 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 386 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 389 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 392 · C++ access: `public` · pure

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

Header line 395 · C++ access: `public` · callable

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

Header line 57 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnStateLockOnStartDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnStateLockOnEndDelegate

Header line 60 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnStateLockOnEndDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnStateAiming_StartDelegate

Header line 63 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnStateAiming_StartDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnStateAiming_EndDelegate

Header line 66 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnStateAiming_EndDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnActionAimStart_StartDelegate

Header line 69 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnActionAimStart_StartDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnActionAimStart_EndDelegate

Header line 72 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnActionAimStart_EndDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnActionAimEnd_StartDelegate

Header line 75 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnActionAimEnd_StartDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnActionAimEnd_EndDelegate

Header line 78 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnActionAimEnd_EndDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnStateThrowing_StartDelegate

Header line 81 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnStateThrowing_StartDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnStateThrowing_EndDelegate

Header line 84 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnStateThrowing_EndDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnStateClimbing_StartDelegate

Header line 87 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnStateClimbing_StartDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnStateClimbing_EndDelegate

Header line 90 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnStateClimbing_EndDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnComboStartDelegate

Header line 93 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerComboStartDelegate OnComboStartDelegate;
```

Connected types: [FMIASeekerComboStartDelegate](MIASeekerComboStartDelegateDelegate.md).

### OnComboEndDelegate

Header line 96 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnComboEndDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnComboMotionPlayStartDelegate

Header line 99 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnComboMotionPlayStartDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnComboMotionPlayEndDelegate

Header line 102 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnComboMotionPlayEndDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnChangeEquippingBackpackDelegate

Header line 105 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerBoolDelegate OnChangeEquippingBackpackDelegate;
```

Connected types: [FMIASeekerBoolDelegate](MIASeekerBoolDelegateDelegate.md).

### OnPostBeginPlayDelegate

Header line 108 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnPostBeginPlayDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnAttackedDelegate

Header line 111 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnAttackedDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnAilmentChangeStateDelegate

Header line 114 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnAilmentChangeStateDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### OnUpdatedMaxWalkSpeedDelegate

Header line 117 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerVoidDelegate OnUpdatedMaxWalkSpeedDelegate;
```

Connected types: [FMIASeekerVoidDelegate](MIASeekerVoidDelegateDelegate.md).

### DamageReactRateThresholdSmall

Header line 120 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DamageReactRateThresholdSmall;
```

### DamageReactRateThresholdMidium

Header line 123 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DamageReactRateThresholdMidium;
```

### DamageKnockbackSmall

Header line 126 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DamageKnockbackSmall;
```

### DamageKnockbackMidium

Header line 129 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DamageKnockbackMidium;
```

### DamageKnockbackLarge

Header line 132 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DamageKnockbackLarge;
```

### SettingInfoSetPath

Header line 135 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FSoftObjectPath SettingInfoSetPath;
```

### MovementParamSet

Header line 138 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerMovementParamSet* MovementParamSet;
```

Connected types: [UMIASeekerMovementParamSet](MIASeekerMovementParamSet.md).

### MeleeAttackInfoSet

Header line 141 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerMeleeAttackInfoSet* MeleeAttackInfoSet;
```

Connected types: [UMIASeekerMeleeAttackInfoSet](MIASeekerMeleeAttackInfoSet.md).

### MeleeAttackMontageInfoSet

Header line 144 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerMeleeAttackMontageInfoSet* MeleeAttackMontageInfoSet;
```

Connected types: [UMIASeekerMeleeAttackMontageInfoSet](MIASeekerMeleeAttackMontageInfoSet.md).

### RangedAttackInfoSet

Header line 147 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerRangedAttackInfoSet* RangedAttackInfoSet;
```

Connected types: [UMIASeekerRangedAttackInfoSet](MIASeekerRangedAttackInfoSet.md).

### ComboInfoSet

Header line 150 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerComboInfoSet* ComboInfoSet;
```

Connected types: [UMIASeekerComboInfoSet](MIASeekerComboInfoSet.md).

### DamageReactInfoSet

Header line 153 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerDamageReactInfoSet* DamageReactInfoSet;
```

Connected types: [UMIASeekerDamageReactInfoSet](MIASeekerDamageReactInfoSet.md).

### DyingAndDeathInfoSet

Header line 156 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerDyingAndDeathInfoSet* DyingAndDeathInfoSet;
```

Connected types: [UMIASeekerDyingAndDeathInfoSet](MIASeekerDyingAndDeathInfoSet.md).

### EvadeInfoSet

Header line 159 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerEvadeInfoSet* EvadeInfoSet;
```

Connected types: [UMIASeekerEvadeInfoSet](MIASeekerEvadeInfoSet.md).

### LayeredBlendInfoSet

Header line 162 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerLayeredBlendInfoSet* LayeredBlendInfoSet;
```

Connected types: [UMIASeekerLayeredBlendInfoSet](MIASeekerLayeredBlendInfoSet.md).

### JumpInfoSet

Header line 165 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerJumpInfoSet* JumpInfoSet;
```

Connected types: [UMIASeekerJumpInfoSet](MIASeekerJumpInfoSet.md).

### LockOnInfoSet

Header line 168 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerLockOnInfoSet* LockOnInfoSet;
```

Connected types: [UMIASeekerLockOnInfoSet](MIASeekerLockOnInfoSet.md).

### MiddleWaistInfoSet

Header line 171 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerMiddleWaistInfoSet* MiddleWaistInfoSet;
```

Connected types: [UMIASeekerMiddleWaistInfoSet](MIASeekerMiddleWaistInfoSet.md).

### AimAnims

Header line 174 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<FGameplayTag, FMIASeekerAimAnimSet> AimAnims;
```

Connected types: [FMIASeekerAimAnimSet](MIASeekerAimAnimSet.md).

### bFullCharged

Header line 177 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bFullCharged;
```

### bEquippingBackpack

Header line 180 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bEquippingBackpack;
```

### HoldingItemManagerComponent

Header line 183 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAHoldingItemManagerComponent* HoldingItemManagerComponent;
```

Connected types: [UMIAHoldingItemManagerComponent](MIAHoldingItemManagerComponent.md).

### ModularCharacterComponent

Header line 186 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAModularCharacterComponent* ModularCharacterComponent;
```

Connected types: [UMIAModularCharacterComponent](MIAModularCharacterComponent.md).

### FacialManagerComponent

Header line 189 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAFacialManagerComponent* FacialManagerComponent;
```

Connected types: [UMIAFacialManagerComponent](MIAFacialManagerComponent.md).

### WaterSurfaceEffectComponent

Header line 192 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAWaterSurfaceEffectComponent* WaterSurfaceEffectComponent;
```

Connected types: [UMIAWaterSurfaceEffectComponent](MIAWaterSurfaceEffectComponent.md).

### BloodyExpressionComponent

Header line 195 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIABloodyExpressionComponent* BloodyExpressionComponent;
```

Connected types: [UMIABloodyExpressionComponent](MIABloodyExpressionComponent.md).

### USoundVowelComponent

Header line 198 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UUSoundVowelComponent* USoundVowelComponent;
```

Connected types: [UUSoundVowelComponent](../USoundPlugin/USoundVowelComponent.md).

### KnockbackLaunchPower

Header line 201 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float KnockbackLaunchPower;
```

### bIgnoreKnockback

Header line 204 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIgnoreKnockback;
```

### LockOnTarget

Header line 207 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TWeakObjectPtr<AActor> LockOnTarget;
```

### ComboTarget

Header line 210 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TWeakObjectPtr<AActor> ComboTarget;
```

### NearDeathRate

Header line 213 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float NearDeathRate;
```

### CurrentFallDamageType

Header line 216 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMIASeekerFallDamageType CurrentFallDamageType;
```

Connected types: [EMIASeekerFallDamageType](EMIASeekerFallDamageType.md).

### BindTimeByFootholdTrap

Header line 219 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float BindTimeByFootholdTrap;
```

### BindTimeBySpidersThreadTrap

Header line 222 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float BindTimeBySpidersThreadTrap;
```

### BloodSplashEffectNumMax

Header line 225 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 BloodSplashEffectNumMax;
```

### NearDeathEffectDurationTime

Header line 228 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float NearDeathEffectDurationTime;
```

### DetrimentalEffectDamageLimitScale

Header line 231 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DetrimentalEffectDamageLimitScale;
```

### CurrentComboTarget

Header line 234 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TWeakObjectPtr<AActor> CurrentComboTarget;
```

### SettingInfoSet

Header line 237 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIACompositeSettingInfoSet* SettingInfoSet;
```

Connected types: [UMIACompositeSettingInfoSet](MIACompositeSettingInfoSet.md).

### LoadedLayeredBlendInfo

Header line 240 · C++ `public` · read/write in Blueprint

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
