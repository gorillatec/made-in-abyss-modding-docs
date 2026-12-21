# AMIACharacterBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 129 · C++ access: `public` · callable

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

Header line 132 · C++ access: `public` · callable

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

Header line 135 · C++ access: `public` · callable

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

Header line 138 · C++ access: `public` · callable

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

Header line 141 · C++ access: `public` · callable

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

Header line 144 · C++ access: `public` · callable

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

Header line 147 · C++ access: `public` · callable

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

Header line 150 · C++ access: `public` · callable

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

Header line 153 · C++ access: `public` · callable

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

Header line 156 · C++ access: `public` · callable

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

Header line 159 · C++ access: `public` · callable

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

Header line 162 · C++ access: `public` · callable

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

Header line 165 · C++ access: `public` · callable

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

Header line 168 · C++ access: `public` · callable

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

Header line 171 · C++ access: `public` · callable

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

Header line 174 · C++ access: `public` · callable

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

Header line 177 · C++ access: `public` · callable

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

Header line 180 · C++ access: `public` · callable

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

Header line 183 · C++ access: `public` · callable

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

Header line 186 · C++ access: `public` · overridable native event; callable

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

Header line 189 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 192 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 195 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 198 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 201 · C++ access: `public` · overridable native event; callable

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

Header line 204 · C++ access: `public` · callable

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

Header line 207 · C++ access: `public` · callable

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

Header line 210 · C++ access: `public` · callable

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

Header line 213 · C++ access: `public` · callable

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

Header line 216 · C++ access: `public` · pure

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

Header line 219 · C++ access: `public` · pure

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

Header line 222 · C++ access: `public` · pure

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

Header line 225 · C++ access: `public` · pure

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

Header line 228 · C++ access: `public` · overridable native event; pure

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

Header line 231 · C++ access: `public` · pure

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

Header line 234 · C++ access: `public` · pure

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

Header line 237 · C++ access: `public` · pure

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

Header line 240 · C++ access: `public` · pure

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

Header line 243 · C++ access: `public` · callable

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

Header line 246 · C++ access: `public` · pure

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

Header line 249 · C++ access: `public` · pure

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

Header line 252 · C++ access: `public` · pure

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

Header line 255 · C++ access: `public` · pure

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

Header line 258 · C++ access: `public` · pure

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

Header line 261 · C++ access: `public` · pure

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

Header line 264 · C++ access: `public` · callable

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

Header line 267 · C++ access: `public` · pure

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

Header line 270 · C++ access: `public` · pure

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

Header line 273 · C++ access: `public` · pure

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

Header line 276 · C++ access: `public` · callable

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

Header line 279 · C++ access: `public` · callable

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

Header line 282 · C++ access: `public` · callable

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

Header line 285 · C++ access: `public` · callable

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

Header line 288 · C++ access: `public` · callable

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

Header line 291 · C++ access: `public` · callable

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

Header line 294 · C++ access: `public` · callable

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

Header line 297 · C++ access: `public` · pure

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

Header line 300 · C++ access: `public` · callable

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

Header line 303 · C++ access: `public` · callable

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

Header line 306 · C++ access: `public` · callable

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

Header line 309 · C++ access: `public` · callable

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

Header line 312 · C++ access: `public` · callable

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

Header line 315 · C++ access: `public` · callable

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

Header line 320 · C++ access: `public` · pure (UE4 const/output rule)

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

Header line 323 · C++ access: `public` · pure (UE4 const/output rule)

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

Header line 48 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAAbilitySystemComponent* AbilitySystemComponent;
```

Connected types: [UMIAAbilitySystemComponent](MIAAbilitySystemComponent.md).

### GameplayAbilitySet

Header line 51 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAGameplayAbilitySet* GameplayAbilitySet;
```

Connected types: [UMIAGameplayAbilitySet](MIAGameplayAbilitySet.md).

### PassiveGameplayEffects

Header line 54 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<TSubclassOf<UGameplayEffect>> PassiveGameplayEffects;
```

### AttributeSet

Header line 57 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAAttributeSet* AttributeSet;
```

Connected types: [UMIAAttributeSet](MIAAttributeSet.md).

### bAbilitiesInitialized

Header line 60 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 bAbilitiesInitialized;
```

### FootIKComponent

Header line 63 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UFootIKComponent* FootIKComponent;
```

Connected types: [UFootIKComponent](FootIKComponent.md).

### ActionVoiceComponent

Header line 66 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAActionVoiceComponent* ActionVoiceComponent;
```

Connected types: [UMIAActionVoiceComponent](MIAActionVoiceComponent.md).

### RefAnimInstance

Header line 69 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAAnimInstanceBase* RefAnimInstance;
```

Connected types: [UMIAAnimInstanceBase](MIAAnimInstanceBase.md).

### CharacterLevel

Header line 72 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 CharacterLevel;
```

### CurrentAbilities

Header line 75 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
TSet<UMIAGameplayAbility*> CurrentAbilities;
```

Connected types: [UMIAGameplayAbility](MIAGameplayAbility.md).

### bIsDisabled

Header line 79 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsDisabled;
```

### bIsHided

Header line 82 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsHided;
```

### bDisableSoundNotify

Header line 85 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
bool bDisableSoundNotify;
```

### bDisableEffectNotify

Header line 88 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
bool bDisableEffectNotify;
```

### bDisableFacialNotify

Header line 91 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
bool bDisableFacialNotify;
```

### LastDamageCauser

Header line 94 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TWeakObjectPtr<AActor> LastDamageCauser;
```

### LookAtClampOutside

Header line 97 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LookAtClampOutside;
```

### LookAtClampInside

Header line 100 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LookAtClampInside;
```

### OnStateStartDelegate

Header line 103 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterStateDelegate OnStateStartDelegate;
```

Connected types: [FMIACharacterStateDelegate](MIACharacterStateDelegateDelegate.md).

### OnStateEndDelegate

Header line 106 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterStateDelegate OnStateEndDelegate;
```

Connected types: [FMIACharacterStateDelegate](MIACharacterStateDelegateDelegate.md).

### OnTagNotifyBeginDelegate

Header line 109 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterTagNotifyBeginDelegate OnTagNotifyBeginDelegate;
```

Connected types: [FMIACharacterTagNotifyBeginDelegate](MIACharacterTagNotifyBeginDelegateDelegate.md).

### OnTagNotifyEndDelegate

Header line 112 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterTagNotifyEndDelegate OnTagNotifyEndDelegate;
```

Connected types: [FMIACharacterTagNotifyEndDelegate](MIACharacterTagNotifyEndDelegateDelegate.md).

### OnTagNotifyTickDelegate

Header line 115 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterTagNotifyTickDelegate OnTagNotifyTickDelegate;
```

Connected types: [FMIACharacterTagNotifyTickDelegate](MIACharacterTagNotifyTickDelegateDelegate.md).

### bUseSignificance

Header line 118 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bUseSignificance;
```

### DefaultSignificance

Header line 121 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMIASignificanceLevel DefaultSignificance;
```

Connected types: [EMIASignificanceLevel](EMIASignificanceLevel.md).

### SignificanceDistance

Header line 124 · C++ `public` · read/write in Blueprint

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
