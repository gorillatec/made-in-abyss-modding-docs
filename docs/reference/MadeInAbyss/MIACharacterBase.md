# AMIACharacterBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared character behavior and data; extends character.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIACharacterBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIACharacterBase : public ACharacter, public IAbilitySystemInterface, public IGameplayTagAssetInterface, public IMIAGameplayTagsNotify, public IMIACharacterInterface, public IMIATargetedInterface, public IMIASignificanceManageable, public IMIAEventInterface
```

## Inheritance and interfaces

- `ACharacter` (engine/external)
- `IAbilitySystemInterface` (engine/external)
- `IGameplayTagAssetInterface` (engine/external)
- [IMIAGameplayTagsNotify](MIAGameplayTagsNotify.md)
- [IMIACharacterInterface](MIACharacterInterface.md)
- [IMIATargetedInterface](MIATargetedInterface.md)
- [IMIASignificanceManageable](MIASignificanceManageable.md)
- [IMIAEventInterface](MIAEventInterface.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [TryActivateAbilityByTagWithArgument](#fn-tryactivateabilitybytagwithargument) | callable |
| [TryActivateAbilityByTag](#fn-tryactivateabilitybytag) | callable |
| [StartSpecificationMovementMode](#fn-startspecificationmovementmode) | callable |
| [SetUseLookAt](#fn-setuselookat) | callable |
| [SetTickInterval](#fn-settickinterval) | callable |
| [SetMaxAccel](#fn-setmaxaccel) | callable |
| [SetLookAtTargetActor](#fn-setlookattargetactor) | callable |
| [SetLookAtClampForEyes](#fn-setlookatclampforeyes) | callable |
| [SetHide](#fn-sethide) | callable |
| [SetHealth](#fn-sethealth) | callable |
| [SetDisable](#fn-setdisable) | callable |
| [SetCheatFlying](#fn-setcheatflying) | callable |
| [SetCharacterLevel](#fn-setcharacterlevel) | callable |
| [SetAnimInstanceClass](#fn-setaniminstanceclass) | callable |
| [ResetLookAtClampForEyes](#fn-resetlookatclampforeyes) | callable |
| [ResetGameplayTag](#fn-resetgameplaytag) | callable |
| [RemoveGameplayTags](#fn-removegameplaytags) | callable |
| [RemoveGameplayTag](#fn-removegameplaytag) | callable |
| [ReleaseTrap](#fn-releasetrap) | callable |
| [OnReleaseTrap](#fn-onreleasetrap) | overridable native event; callable |
| [OnMoveSpeedChanged](#fn-onmovespeedchanged) | Blueprint implementation event; callable |
| [OnHiddenInGame](#fn-onhiddeningame) | Blueprint implementation event; callable |
| [OnHealthChanged](#fn-onhealthchanged) | Blueprint implementation event; callable |
| [OnDamaged](#fn-ondamaged) | Blueprint implementation event; callable |
| [OnBindByTrap](#fn-onbindbytrap) | overridable native event; callable |
| [OnAbilityEnded](#fn-onabilityended) | callable |
| [OnAbilityActivated](#fn-onabilityactivated) | callable |
| [Knockback](#fn-knockback) | callable |
| [JackUpLocations](#fn-jackuplocations) | callable |
| [IsTrapTarget](#fn-istraptarget) | pure |
| [IsCheatFlying](#fn-ischeatflying) | pure |
| [HasGameplayTag](#fn-hasgameplaytag) | pure |
| [HasAnyMatchingGameplayTags](#fn-hasanymatchinggameplaytags) | pure |
| [GetUnderLocation](#fn-getunderlocation) | overridable native event; pure |
| [GetShotTargetClosestLocation](#fn-getshottargetclosestlocation) | pure |
| [GetRootMotionVelocity](#fn-getrootmotionvelocity) | pure |
| [GetOwnedGameplayTags](#fn-getownedgameplaytags) | pure |
| [GetMoveSpeed](#fn-getmovespeed) | pure |
| [GetMovementSpeedScale](#fn-getmovementspeedscale) | callable |
| [GetMovementMode](#fn-getmovementmode) | pure |
| [GetMaxHealth](#fn-getmaxhealth) | pure |
| [GetJackUpLocation](#fn-getjackuplocation) | pure |
| [GetIsDead](#fn-getisdead) | pure |
| [GetHealth](#fn-gethealth) | pure |
| [GetChargeTargetLocations](#fn-getchargetargetlocations) | pure |
| [GetChargeTargetClosestLocation](#fn-getchargetargetclosestlocation) | callable |
| [GetCharacterLevel](#fn-getcharacterlevel) | pure |
| [GetCDO](#fn-getcdo) | pure |
| [GetBindTimeByTrap](#fn-getbindtimebytrap) | pure |
| [FindIdealNearestTarget](#fn-findidealnearesttarget) | callable |
| [EndSpecificationMovementMode](#fn-endspecificationmovementmode) | callable |
| [EnableFootIK](#fn-enablefootik) | callable |
| [EnableCollisionForWorldCollision](#fn-enablecollisionforworldcollision) | callable |
| [DumpGameplayTags](#fn-dumpgameplaytags) | callable |
| [DisableFootIK](#fn-disablefootik) | callable |
| [DisableCollisionForWorldCollision](#fn-disablecollisionforworldcollision) | callable |
| [CanActivateAbilityByTag](#fn-canactivateabilitybytag) | pure |
| [Call_OnStateStart](#fn-call_onstatestart) | callable |
| [Call_OnStateEnd](#fn-call_onstateend) | callable |
| [BranchHasAnyMatchingGameplayTags](#fn-branchhasanymatchinggameplaytags) | callable |
| [BindByTrap](#fn-bindbytrap) | callable |
| [AddGameplayTags](#fn-addgameplaytags) | callable |
| [AddGameplayTag](#fn-addgameplaytag) | callable |
| [HasMatchingGameplayTag](#fn-hasmatchinggameplaytag) | pure (UE4 const/output rule) |
| [HasAllMatchingGameplayTags](#fn-hasallmatchinggameplaytags) | pure (UE4 const/output rule) |

<a id="fn-tryactivateabilitybytagwithargument"></a>
### TryActivateAbilityByTagWithArgument


<!-- auto-summary:methods:TryActivateAbilityByTagWithArgument -->

> **Summary.** Activation determines success.

```cpp
UFUNCTION(BlueprintCallable)
bool TryActivateAbilityByTagWithArgument(FGameplayTag Tag, const FMIAExecAbilityArgument& args);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tag` | Input | `FGameplayTag` | — |
| `args` | Input | `const FMIAExecAbilityArgument&` | [FMIAExecAbilityArgument](MIAExecAbilityArgument.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-tryactivateabilitybytag"></a>
### TryActivateAbilityByTag


<!-- auto-summary:methods:TryActivateAbilityByTag -->

> **Summary.** Performs try activate ability by tag using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
bool TryActivateAbilityByTag(FGameplayTag Tag);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tag` | Input | `FGameplayTag` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-startspecificationmovementmode"></a>
### StartSpecificationMovementMode


<!-- auto-summary:methods:StartSpecificationMovementMode -->

> **Summary.** Virtual movement mode change followed by movement stop.

```cpp
UFUNCTION(BlueprintCallable)
void StartSpecificationMovementMode(TEnumAsByte<EMovementMode> Mode, EMIACustomMovementMode customMode, bool bCheatFlying);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Mode` | Input | `TEnumAsByte<EMovementMode>` | — |
| `customMode` | Input | `EMIACustomMovementMode` | [EMIACustomMovementMode](EMIACustomMovementMode.md) |
| `bCheatFlying` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setuselookat"></a>
### SetUseLookAt


<!-- auto-summary:methods:SetUseLookAt -->

> **Summary.** Sets use look at.

```cpp
UFUNCTION(BlueprintCallable)
void SetUseLookAt(bool bUseLookAt);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bUseLookAt` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-settickinterval"></a>
### SetTickInterval


<!-- auto-summary:methods:SetTickInterval -->

> **Summary.** Sets or updates tick interval.

```cpp
UFUNCTION(BlueprintCallable)
void SetTickInterval(float Interval);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Interval` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setmaxaccel"></a>
### SetMaxAccel


<!-- auto-summary:methods:SetMaxAccel -->

> **Summary.** Force maximum acceleration flag, independent of the acceleration value.

```cpp
UFUNCTION(BlueprintCallable)
void SetMaxAccel(bool bMaxAccel);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bMaxAccel` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setlookattargetactor"></a>
### SetLookAtTargetActor


<!-- auto-summary:methods:SetLookAtTargetActor -->

> **Summary.** Sets look at target actor.

```cpp
UFUNCTION(BlueprintCallable)
void SetLookAtTargetActor(AActor* Actor, bool bReset);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Actor` | Input | `AActor*` | — |
| `bReset` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setlookatclampforeyes"></a>
### SetLookAtClampForEyes


<!-- auto-summary:methods:SetLookAtClampForEyes -->

> **Summary.** Sets look at clamp for eyes.

```cpp
UFUNCTION(BlueprintCallable)
void SetLookAtClampForEyes(float Outside, float Inside);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Outside` | Input | `float` | — |
| `Inside` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-sethide"></a>
### SetHide


<!-- auto-summary:methods:SetHide -->

> **Summary.** Explicit hides suspend ticks.

```cpp
UFUNCTION(BlueprintCallable)
void SetHide(bool bHide);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bHide` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-sethealth"></a>
### SetHealth


<!-- auto-summary:methods:SetHealth -->

> **Summary.** Sets health.

```cpp
UFUNCTION(BlueprintCallable)
void SetHealth(float NewHealth);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `NewHealth` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setdisable"></a>
### SetDisable


<!-- auto-summary:methods:SetDisable -->

> **Summary.** Sets disable.

```cpp
UFUNCTION(BlueprintCallable)
void SetDisable(bool bDisable);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bDisable` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setcheatflying"></a>
### SetCheatFlying


<!-- auto-summary:methods:SetCheatFlying -->

> **Summary.** Sets cheat flying.

```cpp
UFUNCTION(BlueprintCallable)
void SetCheatFlying(bool bCheatFlying);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bCheatFlying` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setcharacterlevel"></a>
### SetCharacterLevel


<!-- auto-summary:methods:SetCharacterLevel -->

> **Summary.** Sets or updates character level.

```cpp
UFUNCTION(BlueprintCallable)
bool SetCharacterLevel(int32 NewLevel);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `NewLevel` | Input | `int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setaniminstanceclass"></a>
### SetAnimInstanceClass


<!-- auto-summary:methods:SetAnimInstanceClass -->

> **Summary.** Sets anim instance class.

```cpp
UFUNCTION(BlueprintCallable)
void SetAnimInstanceClass(UClass* NewClass);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `NewClass` | Input | `UClass*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-resetlookatclampforeyes"></a>
### ResetLookAtClampForEyes


<!-- auto-summary:methods:ResetLookAtClampForEyes -->

> **Summary.** Resets look at clamp for eyes.

```cpp
UFUNCTION(BlueprintCallable)
void ResetLookAtClampForEyes();
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-resetgameplaytag"></a>
### ResetGameplayTag


<!-- auto-summary:methods:ResetGameplayTag -->

> **Summary.** Resets gameplay tag.

```cpp
UFUNCTION(BlueprintCallable)
void ResetGameplayTag();
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-removegameplaytags"></a>
### RemoveGameplayTags


<!-- auto-summary:methods:RemoveGameplayTags -->

> **Summary.** Removes gameplay tags from the relevant state or collection.

```cpp
UFUNCTION(BlueprintCallable)
void RemoveGameplayTags(const FGameplayTagContainer& TagContainer);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TagContainer` | Input | `const FGameplayTagContainer&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-removegameplaytag"></a>
### RemoveGameplayTag


<!-- auto-summary:methods:RemoveGameplayTag -->

> **Summary.** Removes gameplay tag.

```cpp
UFUNCTION(BlueprintCallable)
void RemoveGameplayTag(FGameplayTag Tag);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tag` | Input | `FGameplayTag` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-releasetrap"></a>
### ReleaseTrap


<!-- auto-summary:methods:ReleaseTrap -->

> **Summary.** Invokes the character trap-release callback.

```cpp
UFUNCTION(BlueprintCallable)
void ReleaseTrap(ETrapType TrapType);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TrapType` | Input | `ETrapType` | [ETrapType](ETrapType.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onreleasetrap"></a>
### OnReleaseTrap


<!-- auto-summary:methods:OnReleaseTrap -->

> **Summary.** Has no local gameplay work; the reviewed native body only releases its value arguments.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnReleaseTrap(ETrapType TrapType);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TrapType` | Input | `ETrapType` | [ETrapType](ETrapType.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onmovespeedchanged"></a>
### OnMoveSpeedChanged


<!-- auto-summary:methods:OnMoveSpeedChanged -->

> **Summary.** Handles the move speed changed event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnMoveSpeedChanged(float deltaValue, const FGameplayTagContainer& EventTags);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaValue` | Input | `float` | — |
| `EventTags` | Input | `const FGameplayTagContainer&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onhiddeningame"></a>
### OnHiddenInGame


<!-- auto-summary:methods:OnHiddenInGame -->

> **Summary.** Handles the hidden in game event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnHiddenInGame(bool bNewHidden);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bNewHidden` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onhealthchanged"></a>
### OnHealthChanged


<!-- auto-summary:methods:OnHealthChanged -->

> **Summary.** Handles the health changed event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnHealthChanged(float deltaValue, const FGameplayTagContainer& EventTags);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaValue` | Input | `float` | — |
| `EventTags` | Input | `const FGameplayTagContainer&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ondamaged"></a>
### OnDamaged


<!-- auto-summary:methods:OnDamaged -->

> **Summary.** Handles the damaged event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnDamaged(float damageAmount, const FHitResult& HitInfo, const FGameplayTagContainer& damageTags, AMIACharacterBase* instigatorCharacter, AActor* DamageCauser);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `damageAmount` | Input | `float` | — |
| `HitInfo` | Input | `const FHitResult&` | — |
| `damageTags` | Input | `const FGameplayTagContainer&` | — |
| `instigatorCharacter` | Input | `AMIACharacterBase*` | [AMIACharacterBase](MIACharacterBase.md) |
| `DamageCauser` | Input | `AActor*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onbindbytrap"></a>
### OnBindByTrap


<!-- auto-summary:methods:OnBindByTrap -->

> **Summary.** Handles the bind by trap event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnBindByTrap(ETrapType TrapType, float& BindTime);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TrapType` | Input | `ETrapType` | [ETrapType](ETrapType.md) |
| `BindTime` | Output reference | `float&` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onabilityended"></a>
### OnAbilityEnded


<!-- auto-summary:methods:OnAbilityEnded -->

> **Summary.** Handles the ability ended event.

```cpp
UFUNCTION(BlueprintCallable)
void OnAbilityEnded(UGameplayAbility* Ability);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Ability` | Input | `UGameplayAbility*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onabilityactivated"></a>
### OnAbilityActivated


<!-- auto-summary:methods:OnAbilityActivated -->

> **Summary.** Handles the ability activated event.

```cpp
UFUNCTION(BlueprintCallable)
void OnAbilityActivated(UGameplayAbility* Ability);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Ability` | Input | `UGameplayAbility*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-knockback"></a>
### Knockback


<!-- auto-summary:methods:Knockback -->

> **Summary.** Performs knockback using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void Knockback(const FVector KnockbackDir, float LaunchVelocity);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `KnockbackDir` | Input | `const FVector` | — |
| `LaunchVelocity` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-jackuplocations"></a>
### JackUpLocations


<!-- auto-summary:methods:JackUpLocations -->

> **Summary.** The array version repeats the same per-location trace.

```cpp
UFUNCTION(BlueprintCallable)
void JackUpLocations(TArray<FVector>& Locations, float jackUpHeight);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Locations` | Output reference | `TArray<FVector>&` | — |
| `jackUpHeight` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-istraptarget"></a>
### IsTrapTarget


<!-- auto-summary:methods:IsTrapTarget -->

> **Summary.** Always returns false.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsTrapTarget(ETrapType TrapType) const;
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TrapType` | Input | `ETrapType` | [ETrapType](ETrapType.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ischeatflying"></a>
### IsCheatFlying


<!-- auto-summary:methods:IsCheatFlying -->

> **Summary.** Reads the same movement bit used by SetCheatFlying.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsCheatFlying() const;
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-hasgameplaytag"></a>
### HasGameplayTag


<!-- auto-summary:methods:HasGameplayTag -->

> **Summary.** Checks whether the character owns the requested gameplay tag.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool HasGameplayTag(const FGameplayTag& Tag) const;
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tag` | Input | `const FGameplayTag&` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-hasanymatchinggameplaytags"></a>
### HasAnyMatchingGameplayTags


<!-- auto-summary:methods:HasAnyMatchingGameplayTags -->

> **Summary.** Checks whether the actor has any of the requested gameplay tags.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool HasAnyMatchingGameplayTags(const FGameplayTagContainer& TagContainer) const;
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TagContainer` | Input | `const FGameplayTagContainer&` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getunderlocation"></a>
### GetUnderLocation


<!-- auto-summary:methods:GetUnderLocation -->

> **Summary.** Writes the location.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent, BlueprintPure)
FVector GetUnderLocation() const;
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getshottargetclosestlocation"></a>
### GetShotTargetClosestLocation


<!-- auto-summary:methods:GetShotTargetClosestLocation -->

> **Summary.** Returns point.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FVector GetShotTargetClosestLocation(const AActor* Shooter, const bool bWeak) const;
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Shooter` | Input | `const AActor*` | — |
| `bWeak` | Input | `const bool` | — |
| Return value | Output | `FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getrootmotionvelocity"></a>
### GetRootMotionVelocity


<!-- auto-summary:methods:GetRootMotionVelocity -->

> **Summary.** Reads cached root motion velocity even when root motion is inactive.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FVector GetRootMotionVelocity() const;
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getownedgameplaytags"></a>
### GetOwnedGameplayTags


<!-- auto-summary:methods:GetOwnedGameplayTags -->

> **Summary.** Writes tag container output values.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
void GetOwnedGameplayTags(FGameplayTagContainer& TagContainer) const;
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TagContainer` | Output reference | `FGameplayTagContainer&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmovespeed"></a>
### GetMoveSpeed


<!-- auto-summary:methods:GetMoveSpeed -->

> **Summary.** Returns move speed data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetMoveSpeed() const;
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmovementspeedscale"></a>
### GetMovementSpeedScale


<!-- auto-summary:methods:GetMovementSpeedScale -->

> **Summary.** Returns movement speed scale data or state.

```cpp
UFUNCTION(BlueprintCallable)
float GetMovementSpeedScale();
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmovementmode"></a>
### GetMovementMode


<!-- auto-summary:methods:GetMovementMode -->

> **Summary.** Character movement mode byte.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
TEnumAsByte<EMovementMode> GetMovementMode() const;
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `TEnumAsByte<EMovementMode>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmaxhealth"></a>
### GetMaxHealth


<!-- auto-summary:methods:GetMaxHealth -->

> **Summary.** Returns max health.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetMaxHealth() const;
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getjackuplocation"></a>
### GetJackUpLocation


<!-- auto-summary:methods:GetJackUpLocation -->

> **Summary.** Trace channel 14.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FVector GetJackUpLocation(const FVector& Location, float jackUpHeight) const;
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Location` | Input | `const FVector&` | — |
| `jackUpHeight` | Input | `float` | — |
| Return value | Output | `FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getisdead"></a>
### GetIsDead


<!-- auto-summary:methods:GetIsDead -->

> **Summary.** Returns is dead.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool GetIsDead() const;
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-gethealth"></a>
### GetHealth


<!-- auto-summary:methods:GetHealth -->

> **Summary.** Returns health.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetHealth() const;
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getchargetargetlocations"></a>
### GetChargeTargetLocations


<!-- auto-summary:methods:GetChargeTargetLocations -->

> **Summary.** Writes locations output values.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
void GetChargeTargetLocations(TArray<FVector>& Locations, const bool bWeak) const;
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Locations` | Output reference | `TArray<FVector>&` | — |
| `bWeak` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getchargetargetclosestlocation"></a>
### GetChargeTargetClosestLocation


<!-- auto-summary:methods:GetChargeTargetClosestLocation -->

> **Summary.** Returns charge target closest location data or state.

```cpp
UFUNCTION(BlueprintCallable)
FVector GetChargeTargetClosestLocation(const ACharacter* Character, TEnumAsByte<ECollisionChannel> TraceChannel, const bool bWeak);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Character` | Input | `const ACharacter*` | — |
| `TraceChannel` | Input | `TEnumAsByte<ECollisionChannel>` | — |
| `bWeak` | Input | `const bool` | — |
| Return value | Output | `FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcharacterlevel"></a>
### GetCharacterLevel


<!-- auto-summary:methods:GetCharacterLevel -->

> **Summary.** Returns character level data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetCharacterLevel() const;
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcdo"></a>
### GetCDO


<!-- auto-summary:methods:GetCDO -->

> **Summary.** Runtime class default object, including Blueprint subclasses.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
AMIACharacterBase* GetCDO();
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `AMIACharacterBase*` | [AMIACharacterBase](MIACharacterBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getbindtimebytrap"></a>
### GetBindTimeByTrap


<!-- auto-summary:methods:GetBindTimeByTrap -->

> **Summary.** Returns bind time by trap data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetBindTimeByTrap(ETrapType TrapType) const;
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TrapType` | Input | `ETrapType` | [ETrapType](ETrapType.md) |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-findidealnearesttarget"></a>
### FindIdealNearestTarget


<!-- auto-summary:methods:FindIdealNearestTarget -->

> **Summary.** Half-FOV cosine test and ascending distance minus bonus times the alignment cubed.

```cpp
UFUNCTION(BlueprintCallable)
AActor* FindIdealNearestTarget(const TArray<AActor*>& InActors, const float FOVDegree, const float BonusDist);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InActors` | Input | `const TArray<AActor*>&` | — |
| `FOVDegree` | Input | `const float` | — |
| `BonusDist` | Input | `const float` | — |
| Return value | Output | `AActor*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-endspecificationmovementmode"></a>
### EndSpecificationMovementMode


<!-- auto-summary:methods:EndSpecificationMovementMode -->

> **Summary.** Without a forced mode, the movement air query chooses falling or walking.

```cpp
UFUNCTION(BlueprintCallable)
void EndSpecificationMovementMode(TEnumAsByte<EMovementMode> forceMode);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `forceMode` | Input | `TEnumAsByte<EMovementMode>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-enablefootik"></a>
### EnableFootIK


<!-- auto-summary:methods:EnableFootIK -->

> **Summary.** Enables foot item kind behavior.

```cpp
UFUNCTION(BlueprintCallable)
void EnableFootIK(bool bEnable);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bEnable` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-enablecollisionforworldcollision"></a>
### EnableCollisionForWorldCollision


<!-- auto-summary:methods:EnableCollisionForWorldCollision -->

> **Summary.** Only WorldStatic and WorldDynamic are changed.

```cpp
UFUNCTION(BlueprintCallable)
void EnableCollisionForWorldCollision(bool bEnable);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bEnable` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-dumpgameplaytags"></a>
### DumpGameplayTags


<!-- auto-summary:methods:DumpGameplayTags -->

> **Summary.** Performs dump gameplay tags using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure=false)
void DumpGameplayTags(bool bIsDisplay) const;
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bIsDisplay` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-disablefootik"></a>
### DisableFootIK


<!-- auto-summary:methods:DisableFootIK -->

> **Summary.** Disables foot ik.

```cpp
UFUNCTION(BlueprintCallable)
void DisableFootIK(bool bDisable);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bDisable` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-disablecollisionforworldcollision"></a>
### DisableCollisionForWorldCollision


<!-- auto-summary:methods:DisableCollisionForWorldCollision -->

> **Summary.** Same two channel writes with inverted condition.

```cpp
UFUNCTION(BlueprintCallable)
void DisableCollisionForWorldCollision(bool bDisable);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bDisable` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canactivateabilitybytag"></a>
### CanActivateAbilityByTag


<!-- auto-summary:methods:CanActivateAbilityByTag -->

> **Summary.** Scans both explicit and parent tags.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool CanActivateAbilityByTag(FGameplayTag Tag) const;
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tag` | Input | `FGameplayTag` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-call_onstatestart"></a>
### Call_OnStateStart


<!-- auto-summary:methods:Call_OnStateStart -->

> **Summary.** Performs call on state start using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void Call_OnStateStart(FGameplayTagContainer inTags, FGameplayTagContainer addedTags);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `inTags` | Input | `FGameplayTagContainer` | — |
| `addedTags` | Input | `FGameplayTagContainer` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-call_onstateend"></a>
### Call_OnStateEnd


<!-- auto-summary:methods:Call_OnStateEnd -->

> **Summary.** Performs call on state end using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void Call_OnStateEnd(FGameplayTagContainer inTags, FGameplayTagContainer removedTags);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `inTags` | Input | `FGameplayTagContainer` | — |
| `removedTags` | Input | `FGameplayTagContainer` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-branchhasanymatchinggameplaytags"></a>
### BranchHasAnyMatchingGameplayTags


<!-- auto-summary:methods:BranchHasAnyMatchingGameplayTags -->

> **Summary.** Selects the matching branch when the actor has one of the requested gameplay tags.

```cpp
UFUNCTION(BlueprintCallable)
void BranchHasAnyMatchingGameplayTags(EMIAErrorCodeEnum& OutPin, const FGameplayTagContainer TagContainer);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OutPin` | Output reference | `EMIAErrorCodeEnum&` | [EMIAErrorCodeEnum](EMIAErrorCodeEnum.md) |
| `TagContainer` | Input | `const FGameplayTagContainer` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bindbytrap"></a>
### BindByTrap


<!-- auto-summary:methods:BindByTrap -->

> **Summary.** Checks trap eligibility, then starts the bind and returns its duration.

```cpp
UFUNCTION(BlueprintCallable)
bool BindByTrap(ETrapType TrapType, float& BindTime);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TrapType` | Input | `ETrapType` | [ETrapType](ETrapType.md) |
| `BindTime` | Output reference | `float&` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addgameplaytags"></a>
### AddGameplayTags


<!-- auto-summary:methods:AddGameplayTags -->

> **Summary.** Adds gameplay tags.

```cpp
UFUNCTION(BlueprintCallable)
void AddGameplayTags(const FGameplayTagContainer& TagContainer);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TagContainer` | Input | `const FGameplayTagContainer&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addgameplaytag"></a>
### AddGameplayTag


<!-- auto-summary:methods:AddGameplayTag -->

> **Summary.** Adds gameplay tag.

```cpp
UFUNCTION(BlueprintCallable)
void AddGameplayTag(FGameplayTag Tag);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tag` | Input | `FGameplayTag` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-hasmatchinggameplaytag"></a>
### HasMatchingGameplayTag


<!-- auto-summary:methods:HasMatchingGameplayTag -->

> **Summary.** Reports whether matching gameplay tag is present or available.

```cpp
UFUNCTION(BlueprintCallable)
bool HasMatchingGameplayTag(FGameplayTag TagToCheck) const override PURE_VIRTUAL(HasMatchingGameplayTag, return false;);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TagToCheck` | Input | `FGameplayTag` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-hasallmatchinggameplaytags"></a>
### HasAllMatchingGameplayTags


<!-- auto-summary:methods:HasAllMatchingGameplayTags -->

> **Summary.** Reports whether all matching gameplay tags is present or available.

```cpp
UFUNCTION(BlueprintCallable)
bool HasAllMatchingGameplayTags(const FGameplayTagContainer& TagContainer) const override PURE_VIRTUAL(HasAllMatchingGameplayTags, return false;);
```

**Target:** a live `AMIACharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TagContainer` | Input | `const FGameplayTagContainer&` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### AbilitySystemComponent


<!-- auto-summary:fields:AbilitySystemComponent -->

> **Summary.** Reference to the ability system component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAAbilitySystemComponent* AbilitySystemComponent;
```

Connected types: [UMIAAbilitySystemComponent](MIAAbilitySystemComponent.md).

### GameplayAbilitySet


<!-- auto-summary:fields:GameplayAbilitySet -->

> **Summary.** Reference to the gameplay ability set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAGameplayAbilitySet* GameplayAbilitySet;
```

Connected types: [UMIAGameplayAbilitySet](MIAGameplayAbilitySet.md).

### PassiveGameplayEffects


<!-- auto-summary:fields:PassiveGameplayEffects -->

> **Summary.** Collection of passive gameplay effects values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<TSubclassOf<UGameplayEffect>> PassiveGameplayEffects;
```

### AttributeSet


<!-- auto-summary:fields:AttributeSet -->

> **Summary.** Reference to the attribute set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAAttributeSet* AttributeSet;
```

Connected types: [UMIAAttributeSet](MIAAttributeSet.md).

### bAbilitiesInitialized


<!-- auto-summary:fields:bAbilitiesInitialized -->

> **Summary.** Boolean flag for abilities initialized.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 bAbilitiesInitialized;
```

### FootIKComponent


<!-- auto-summary:fields:FootIKComponent -->

> **Summary.** Reference to the foot item kind component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UFootIKComponent* FootIKComponent;
```

Connected types: [UFootIKComponent](FootIKComponent.md).

### ActionVoiceComponent


<!-- auto-summary:fields:ActionVoiceComponent -->

> **Summary.** Reference to the action voice component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAActionVoiceComponent* ActionVoiceComponent;
```

Connected types: [UMIAActionVoiceComponent](MIAActionVoiceComponent.md).

### RefAnimInstance


<!-- auto-summary:fields:RefAnimInstance -->

> **Summary.** Reference to the ref anim instance object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAAnimInstanceBase* RefAnimInstance;
```

Connected types: [UMIAAnimInstanceBase](MIAAnimInstanceBase.md).

### CharacterLevel


<!-- auto-summary:fields:CharacterLevel -->

> **Summary.** Numeric value for character level.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 CharacterLevel;
```

### CurrentAbilities


<!-- auto-summary:fields:CurrentAbilities -->

> **Summary.** Collection of current abilities values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
TSet<UMIAGameplayAbility*> CurrentAbilities;
```

Connected types: [UMIAGameplayAbility](MIAGameplayAbility.md).

### bIsDisabled


<!-- auto-summary:fields:bIsDisabled -->

> **Summary.** Indicates whether the object is marked disabled.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsDisabled;
```

### bIsHided


<!-- auto-summary:fields:bIsHided -->

> **Summary.** Indicates whether the object is marked hided.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsHided;
```

### bDisableSoundNotify


<!-- auto-summary:fields:bDisableSoundNotify -->

> **Summary.** Boolean flag for disable sound notify.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
bool bDisableSoundNotify;
```

### bDisableEffectNotify


<!-- auto-summary:fields:bDisableEffectNotify -->

> **Summary.** Boolean flag for disable effect notify.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
bool bDisableEffectNotify;
```

### bDisableFacialNotify


<!-- auto-summary:fields:bDisableFacialNotify -->

> **Summary.** Boolean flag for disable facial notify.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
bool bDisableFacialNotify;
```

### LastDamageCauser


<!-- auto-summary:fields:LastDamageCauser -->

> **Summary.** Reference to the last damage causer object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TWeakObjectPtr<AActor> LastDamageCauser;
```

### LookAtClampOutside


<!-- auto-summary:fields:LookAtClampOutside -->

> **Summary.** Numeric value for look at clamp outside.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LookAtClampOutside;
```

### LookAtClampInside


<!-- auto-summary:fields:LookAtClampInside -->

> **Summary.** Numeric value for look at clamp inside.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LookAtClampInside;
```

### OnStateStartDelegate


<!-- auto-summary:fields:OnStateStartDelegate -->

> **Summary.** Callback invoked when state start delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterStateDelegate OnStateStartDelegate;
```

Connected types: [FMIACharacterStateDelegate](MIACharacterStateDelegateDelegate.md).

### OnStateEndDelegate


<!-- auto-summary:fields:OnStateEndDelegate -->

> **Summary.** Callback invoked when state end delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterStateDelegate OnStateEndDelegate;
```

Connected types: [FMIACharacterStateDelegate](MIACharacterStateDelegateDelegate.md).

### OnTagNotifyBeginDelegate


<!-- auto-summary:fields:OnTagNotifyBeginDelegate -->

> **Summary.** Callback invoked when tag notify begin delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterTagNotifyBeginDelegate OnTagNotifyBeginDelegate;
```

Connected types: [FMIACharacterTagNotifyBeginDelegate](MIACharacterTagNotifyBeginDelegateDelegate.md).

### OnTagNotifyEndDelegate


<!-- auto-summary:fields:OnTagNotifyEndDelegate -->

> **Summary.** Callback invoked when tag notify end delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterTagNotifyEndDelegate OnTagNotifyEndDelegate;
```

Connected types: [FMIACharacterTagNotifyEndDelegate](MIACharacterTagNotifyEndDelegateDelegate.md).

### OnTagNotifyTickDelegate


<!-- auto-summary:fields:OnTagNotifyTickDelegate -->

> **Summary.** Callback invoked when tag notify tick delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterTagNotifyTickDelegate OnTagNotifyTickDelegate;
```

Connected types: [FMIACharacterTagNotifyTickDelegate](MIACharacterTagNotifyTickDelegateDelegate.md).

### bUseSignificance


<!-- auto-summary:fields:bUseSignificance -->

> **Summary.** Controls whether significance is used.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bUseSignificance;
```

### DefaultSignificance


<!-- auto-summary:fields:DefaultSignificance -->

> **Summary.** Category or mode used for default significance.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMIASignificanceLevel DefaultSignificance;
```

Connected types: [EMIASignificanceLevel](EMIASignificanceLevel.md).

### SignificanceDistance


<!-- auto-summary:fields:SignificanceDistance -->

> **Summary.** Spatial limit or size for significance distance.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SignificanceDistance;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAAICharacterBase](MIAAICharacterBase.md) | Input | [CheckForwardChargeToTarget / Target](MIAAICharacterBase.md#fn-checkforwardchargetotarget) |
| [AMIAAICharacterBase](MIAAICharacterBase.md) | Input | [ComboForwardMove / Target](MIAAICharacterBase.md#fn-comboforwardmove) |
| [AMIAAICharacterBase](MIAAICharacterBase.md) | inherits | parent / interface |
| [AMIAEnemyBase](MIAEnemyBase.md) | Input | [CheckSneaking / TargetActor](MIAEnemyBase.md#fn-checksneaking) |
| [AMIAEnemyBase](MIAEnemyBase.md) | Input | [IsSneaking / TargetActor](MIAEnemyBase.md#fn-issneaking) |
| [AMIAGameModeBase](MIAGameModeBase.md) | Input | [AddParty / Actor](MIAGameModeBase.md#fn-addparty) |
| [AMIAGameModeBase](MIAGameModeBase.md) | Output reference | [GetParty / Actors](MIAGameModeBase.md#fn-getparty) |
| [AMIAGameModeBase](MIAGameModeBase.md) | Output reference | [GetUnconditionalParty / Actors](MIAGameModeBase.md#fn-getunconditionalparty) |
| [AMIAGameModeBase](MIAGameModeBase.md) | property | `Party` |
| [AMIAGameModeBase](MIAGameModeBase.md) | returns | [GetPartyMember](MIAGameModeBase.md#fn-getpartymember) |
| [AMIAPhantomActor](MIAPhantomActor.md) | inherits | parent / interface |
| [AMIAPlayerBase](MIAPlayerBase.md) | Input | [OnAddParty / chara](MIAPlayerBase.md#fn-onaddparty) |
| [AMIAPlayerBase](MIAPlayerBase.md) | Input | [OnDeleteParty / chara](MIAPlayerBase.md#fn-ondeleteparty) |
| [AMIAPlayerBase](MIAPlayerBase.md) | property | `RefSupporterReg` |
| [AMIASeekerNPCBase](MIASeekerNPCBase.md) | inherits | parent / interface |
| [UMIAAnimHumanBase](MIAAnimHumanBase.md) | property | `OwningCharacter` |
| [UMIAGA_CharacterBase](MIAGA_CharacterBase.md) | property | `RefCharacter` |
| [UMIATargetType](MIATargetType.md) | Input | [GetTargets / TargetingCharacter](MIATargetType.md#fn-gettargets) |
| [UMIATwoFootIKAnimInstance](MIATwoFootIKAnimInstance.md) | property | `RefCharacter` |
