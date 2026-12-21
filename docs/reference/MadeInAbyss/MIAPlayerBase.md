# AMIAPlayerBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAPlayerBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAPlayerBase : public AMIASeekerBase, public IMIAPadInterface, public IMIAMontageCancelInterface, public IMIARangedAttackInterface, public IMIAPlayerInterface, public IMIAApplyCurveInterface, public IMIAMoveNotifyInterface, public IMIATriggerVolumeInterface
```

## Inheritance and interfaces

- [AMIASeekerBase](MIASeekerBase.md)
- [IMIAPadInterface](MIAPadInterface.md)
- [IMIAMontageCancelInterface](MIAMontageCancelInterface.md)
- [IMIARangedAttackInterface](MIARangedAttackInterface.md)
- [IMIAPlayerInterface](MIAPlayerInterface.md)
- [IMIAApplyCurveInterface](MIAApplyCurveInterface.md)
- [IMIAMoveNotifyInterface](MIAMoveNotifyInterface.md)
- [IMIATriggerVolumeInterface](MIATriggerVolumeInterface.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [UpdateAbyssCurseDuration](#fn-updateabysscurseduration) | callable |
| [StopGimmickInteraction](#fn-stopgimmickinteraction) | callable |
| [StartPlay](#fn-startplay) | callable |
| [SetupRope](#fn-setuprope) | callable |
| [SetRopeInteractingGimmick](#fn-setropeinteractinggimmick) | callable |
| [SetGenericPurposeInteger](#fn-setgenericpurposeinteger) | callable |
| [ResetTPSCamrera](#fn-resettpscamrera) | callable |
| [RemoveRope](#fn-removerope) | callable |
| [ReleaseRope](#fn-releaserope) | callable |
| [RecoveryByItemId](#fn-recoverybyitemid) | callable |
| [RecoveryByCurrentHoldingItem](#fn-recoverybycurrentholdingitem) | callable |
| [OnWetPants](#fn-onwetpants) | callable |
| [OnUpdateLifeGauge](#fn-onupdatelifegauge) | callable |
| [OnTriggeredRisingLoad](#fn-ontriggeredrisingload) | callable |
| [OnStarving](#fn-onstarving) | callable |
| [OnStartTutorial](#fn-onstarttutorial) | callable |
| [OnSignOfRisingLoad](#fn-onsignofrisingload) | callable |
| [OnSetSettingIndex](#fn-onsetsettingindex) | callable |
| [OnRopeClimbStart](#fn-onropeclimbstart) | callable |
| [OnRopeClimbEnd](#fn-onropeclimbend) | callable |
| [OnRemovedSkill](#fn-onremovedskill) | callable |
| [OnReleasedSkill](#fn-onreleasedskill) | callable |
| [OnLevelLoaded](#fn-onlevelloaded) | callable |
| [OnEnterCliffEdge](#fn-onentercliffedge) | callable |
| [OnEndTutorial](#fn-onendtutorial) | callable |
| [OnDetrimentalEffectChangeState](#fn-ondetrimentaleffectchangestate) | callable |
| [OnDetachedHoldingItem](#fn-ondetachedholdingitem) | callable |
| [OnDeleteParty](#fn-ondeleteparty) | callable |
| [OnDeepWaterSurfaceOut](#fn-ondeepwatersurfaceout) | callable |
| [OnDeepWaterSurfaceIn](#fn-ondeepwatersurfacein) | callable |
| [OnCompletedGeneratePartsMesh](#fn-oncompletedgeneratepartsmesh) | callable |
| [OnClosedDebugMenu](#fn-oncloseddebugmenu) | callable |
| [OnAttachedHoldingItem](#fn-onattachedholdingitem) | callable |
| [OnAilmentChangeState](#fn-onailmentchangestate) | callable |
| [OnAddParty](#fn-onaddparty) | callable |
| [MontageCancel_MontageStop](#fn-montagecancel_montagestop) | callable |
| [IsWearingRoomwear](#fn-iswearingroomwear) | pure |
| [IsSetupRope](#fn-issetuprope) | pure |
| [IsRopeInteractingGimmickRopeVine](#fn-isropeinteractinggimmickropevine) | pure |
| [IsRopeInteractingGimmick](#fn-isropeinteractinggimmick) | pure |
| [IsInSafeHouse](#fn-isinsafehouse) | pure |
| [InterpCapsuleRadius](#fn-interpcapsuleradius) | callable |
| [HydrationByCurrentHoldingItem](#fn-hydrationbycurrentholdingitem) | callable |
| [HasRope](#fn-hasrope) | callable |
| [HasItemKind](#fn-hasitemkind) | pure |
| [HasItemId](#fn-hasitemid) | pure |
| [HasItem](#fn-hasitem) | callable |
| [HasAllItems](#fn-hasallitems) | callable |
| [GetSupporterReg](#fn-getsupporterreg) | pure |
| [GetRopeMontage](#fn-getropemontage) | pure |
| [GetRopeInteractingGimmick](#fn-getropeinteractinggimmick) | pure |
| [GetRopeActor](#fn-getropeactor) | pure |
| [GetMiscMontage](#fn-getmiscmontage) | pure |
| [GetLastInputMoveVector](#fn-getlastinputmovevector) | pure |
| [GetItemListOfKind](#fn-getitemlistofkind) | callable |
| [GetHasItemIdNum](#fn-gethasitemidnum) | pure |
| [GetGenericPurposeInteger](#fn-getgenericpurposeinteger) | pure |
| [GetCurrentStumbleMontage](#fn-getcurrentstumblemontage) | pure |
| [GetCurrentHoldingItemPutInfo](#fn-getcurrentholdingitemputinfo) | pure |
| [GetCurrentHoldingItemButtonActionInfo](#fn-getcurrentholdingitembuttonactioninfo) | pure |
| [GetClimbUsingItemIdleAnim](#fn-getclimbusingitemidleanim) | pure |
| [GetClimbMoveBlendSpace](#fn-getclimbmoveblendspace) | pure |
| [GetCliffStaggerBackMontage](#fn-getcliffstaggerbackmontage) | pure |
| [GetBackPackComponent](#fn-getbackpackcomponent) | pure |
| [ExpandHasItemKind](#fn-expandhasitemkind) | pure |
| [DecItemById](#fn-decitembyid) | callable |
| [DebugSufferAbyssCurse](#fn-debugsufferabysscurse) | callable |
| [DebugIncontinence](#fn-debugincontinence) | callable |
| [DebugChangeHoldingItem](#fn-debugchangeholdingitem) | callable |
| [ConsumeItem](#fn-consumeitem) | callable |
| [CheckStartGimmickInteractAbility](#fn-checkstartgimmickinteractability) | callable |
| [CheckRopeSetForRopeClimb](#fn-checkropesetforropeclimb) | callable |
| [CheckRopeRemove](#fn-checkroperemove) | callable |
| [CheckRopeClimb](#fn-checkropeclimb) | callable |
| [CheckHakenSet](#fn-checkhakenset) | callable |
| [CheckFishing](#fn-checkfishing) | callable |
| [ChangeClothes](#fn-changeclothes) | callable |
| [CatchRope](#fn-catchrope) | callable |
| [CanUseRangedWeapon](#fn-canuserangedweapon) | pure |
| [CanStatusActionMenuShortcut](#fn-canstatusactionmenushortcut) | pure |
| [CanShowWallClimbingIcon](#fn-canshowwallclimbingicon) | pure |
| [CanEvade](#fn-canevade) | pure |
| [CanAutoRetrieveRope](#fn-canautoretrieverope) | pure |
| [CanAddItems](#fn-canadditems) | pure |
| [CanAddItem](#fn-canadditem) | pure |
| [CanAddEvenOneItem](#fn-canaddevenoneitem) | pure |
| [BP_SpawnWeaponBrokenEffect](#fn-bp_spawnweaponbrokeneffect) | Blueprint implementation event; callable |
| [BP_ShowActionHelp](#fn-bp_showactionhelp) | Blueprint implementation event; callable |
| [BP_OnUpdateLifeGauge](#fn-bp_onupdatelifegauge) | Blueprint implementation event; callable |
| [BP_OnStaminaPenaltyWarning](#fn-bp_onstaminapenaltywarning) | Blueprint implementation event; callable |
| [BP_OnRecoveryHealth](#fn-bp_onrecoveryhealth) | Blueprint implementation event; callable |
| [BP_OnPressedShortcutKey](#fn-bp_onpressedshortcutkey) | callable |
| [BP_OnPlayerStartOnWall](#fn-bp_onplayerstartonwall) | Blueprint implementation event; callable |
| [BP_OnHydration](#fn-bp_onhydration) | Blueprint implementation event; callable |
| [BP_OnDetrimentalEffectRemove](#fn-bp_ondetrimentaleffectremove) | Blueprint implementation event; callable |
| [BP_OnDetrimentalEffectAdd](#fn-bp_ondetrimentaleffectadd) | Blueprint implementation event; callable |
| [BP_OnChangedSkillLevel](#fn-bp_onchangedskilllevel) | callable |
| [BP_HideActionHelp](#fn-bp_hideactionhelp) | Blueprint implementation event; callable |
| [BP_GetActionHelp](#fn-bp_getactionhelp) | Blueprint implementation event; callable |
| [BP_CheckInputTalkEvent](#fn-bp_checkinputtalkevent) | Blueprint implementation event; callable |
| [BP_CancelL2R3](#fn-bp_cancell2r3) | Blueprint implementation event; callable |
| [ASSequenceStart](#fn-assequencestart) | callable |
| [ASSequenceEnd](#fn-assequenceend) | callable |
| [ASResetLocationInfo](#fn-asresetlocationinfo) | callable |
| [ASIsBusy](#fn-asisbusy) | callable |
| [AddItems](#fn-additems) | callable |
| [AddItem](#fn-additem) | callable |
| [AddGenericPurposeInteger](#fn-addgenericpurposeinteger) | callable |

<a id="fn-updateabysscurseduration"></a>
### UpdateAbyssCurseDuration

Header line 398 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void UpdateAbyssCurseDuration();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-stopgimmickinteraction"></a>
### StopGimmickInteraction

Header line 401 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void StopGimmickInteraction();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-startplay"></a>
### StartPlay

Header line 404 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void StartPlay();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setuprope"></a>
### SetupRope

Header line 407 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetupRope(int32 ropeId);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ropeId` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setropeinteractinggimmick"></a>
### SetRopeInteractingGimmick

Header line 410 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetRopeInteractingGimmick(AMIAGimmickBase* Gimmick);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Gimmick` | Input | `AMIAGimmickBase*` | [AMIAGimmickBase](MIAGimmickBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setgenericpurposeinteger"></a>
### SetGenericPurposeInteger

Header line 413 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetGenericPurposeInteger(int32 idx, int32 Val);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `idx` | Input | `int32` | — |
| `Val` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-resettpscamrera"></a>
### ResetTPSCamrera

Header line 416 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void ResetTPSCamrera();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-removerope"></a>
### RemoveRope

Header line 419 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void RemoveRope(bool bImmediate);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bImmediate` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-releaserope"></a>
### ReleaseRope

Header line 422 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void ReleaseRope(bool bWantAutoRetrieveRope);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bWantAutoRetrieveRope` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-recoverybyitemid"></a>
### RecoveryByItemId

Header line 425 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void RecoveryByItemId(int32 ItemId);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemId` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-recoverybycurrentholdingitem"></a>
### RecoveryByCurrentHoldingItem

Header line 428 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void RecoveryByCurrentHoldingItem();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onwetpants"></a>
### OnWetPants

Header line 431 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnWetPants(bool bStart);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bStart` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onupdatelifegauge"></a>
### OnUpdateLifeGauge

Header line 434 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnUpdateLifeGauge(float Life);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Life` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ontriggeredrisingload"></a>
### OnTriggeredRisingLoad

Header line 437 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnTriggeredRisingLoad(bool bFlag);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bFlag` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onstarving"></a>
### OnStarving

Header line 440 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnStarving();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onstarttutorial"></a>
### OnStartTutorial

Header line 443 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnStartTutorial(int32 tutorialId);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `tutorialId` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onsignofrisingload"></a>
### OnSignOfRisingLoad

Header line 446 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnSignOfRisingLoad(int32 Step);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Step` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onsetsettingindex"></a>
### OnSetSettingIndex

Header line 450 · C++ access: `protected` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnSetSettingIndex(int32 prevId, int32 newId, EItemKind itemKind);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `prevId` | Input | `int32` | — |
| `newId` | Input | `int32` | — |
| `itemKind` | Input | `EItemKind` | [EItemKind](EItemKind.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onropeclimbstart"></a>
### OnRopeClimbStart

Header line 454 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnRopeClimbStart();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onropeclimbend"></a>
### OnRopeClimbEnd

Header line 457 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnRopeClimbEnd();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onremovedskill"></a>
### OnRemovedSkill

Header line 460 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnRemovedSkill(int32 skillId);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `skillId` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onreleasedskill"></a>
### OnReleasedSkill

Header line 463 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnReleasedSkill(int32 skillId);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `skillId` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onlevelloaded"></a>
### OnLevelLoaded

Header line 466 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnLevelLoaded();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onentercliffedge"></a>
### OnEnterCliffEdge

Header line 469 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnEnterCliffEdge(bool bJumpOff);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bJumpOff` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onendtutorial"></a>
### OnEndTutorial

Header line 472 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnEndTutorial();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ondetrimentaleffectchangestate"></a>
### OnDetrimentalEffectChangeState

Header line 475 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnDetrimentalEffectChangeState();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ondetachedholdingitem"></a>
### OnDetachedHoldingItem

Header line 478 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnDetachedHoldingItem(const FMIAHoldingItemInfo& prevItemInfo);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `prevItemInfo` | Input | `const FMIAHoldingItemInfo&` | [FMIAHoldingItemInfo](MIAHoldingItemInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ondeleteparty"></a>
### OnDeleteParty

Header line 482 · C++ access: `protected` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnDeleteParty(AMIACharacterBase* chara);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `chara` | Input | `AMIACharacterBase*` | [AMIACharacterBase](MIACharacterBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ondeepwatersurfaceout"></a>
### OnDeepWaterSurfaceOut

Header line 485 · C++ access: `protected` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnDeepWaterSurfaceOut();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ondeepwatersurfacein"></a>
### OnDeepWaterSurfaceIn

Header line 488 · C++ access: `protected` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnDeepWaterSurfaceIn(FVector surfaceLoc);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `surfaceLoc` | Input | `FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-oncompletedgeneratepartsmesh"></a>
### OnCompletedGeneratePartsMesh

Header line 492 · C++ access: `private` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnCompletedGeneratePartsMesh();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-oncloseddebugmenu"></a>
### OnClosedDebugMenu

Header line 496 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnClosedDebugMenu();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onattachedholdingitem"></a>
### OnAttachedHoldingItem

Header line 499 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnAttachedHoldingItem(const FMIAHoldingItemInfo& currentItemInfo, const FMIAHoldingItemInfo& prevItemInfo);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `currentItemInfo` | Input | `const FMIAHoldingItemInfo&` | [FMIAHoldingItemInfo](MIAHoldingItemInfo.md) |
| `prevItemInfo` | Input | `const FMIAHoldingItemInfo&` | [FMIAHoldingItemInfo](MIAHoldingItemInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onailmentchangestate"></a>
### OnAilmentChangeState

Header line 502 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnAilmentChangeState(ESettingMotionKind Motion);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Motion` | Input | `ESettingMotionKind` | [ESettingMotionKind](ESettingMotionKind.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onaddparty"></a>
### OnAddParty

Header line 506 · C++ access: `protected` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnAddParty(AMIACharacterBase* chara);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `chara` | Input | `AMIACharacterBase*` | [AMIACharacterBase](MIACharacterBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-montagecancel_montagestop"></a>
### MontageCancel_MontageStop

Header line 510 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void MontageCancel_MontageStop(bool bCancel);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bCancel` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-iswearingroomwear"></a>
### IsWearingRoomwear

Header line 513 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsWearingRoomwear() const;
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-issetuprope"></a>
### IsSetupRope

Header line 516 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsSetupRope(AActor* CheckGimmick) const;
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `CheckGimmick` | Input | `AActor*` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isropeinteractinggimmickropevine"></a>
### IsRopeInteractingGimmickRopeVine

Header line 519 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsRopeInteractingGimmickRopeVine() const;
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isropeinteractinggimmick"></a>
### IsRopeInteractingGimmick

Header line 522 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsRopeInteractingGimmick(AActor* CheckGimmick) const;
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `CheckGimmick` | Input | `AActor*` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isinsafehouse"></a>
### IsInSafeHouse

Header line 525 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsInSafeHouse() const;
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-interpcapsuleradius"></a>
### InterpCapsuleRadius

Header line 528 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void InterpCapsuleRadius(float newRadius, float Duration);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `newRadius` | Input | `float` | — |
| `Duration` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-hydrationbycurrentholdingitem"></a>
### HydrationByCurrentHoldingItem

Header line 531 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void HydrationByCurrentHoldingItem();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-hasrope"></a>
### HasRope

Header line 534 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool HasRope();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-hasitemkind"></a>
### HasItemKind

Header line 537 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool HasItemKind(EItemKind itemKind, bool bCheckRingSlot, bool bCheckBackpack);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `itemKind` | Input | `EItemKind` | [EItemKind](EItemKind.md) |
| `bCheckRingSlot` | Input | `bool` | — |
| `bCheckBackpack` | Input | `bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-hasitemid"></a>
### HasItemId

Header line 540 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool HasItemId(int32 ItemId, bool bCheckRingSlot, bool bCheckBackpack, bool bCheckImportant);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemId` | Input | `int32` | — |
| `bCheckRingSlot` | Input | `bool` | — |
| `bCheckBackpack` | Input | `bool` | — |
| `bCheckImportant` | Input | `bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-hasitem"></a>
### HasItem

Header line 543 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool HasItem(const FGameplayTag& ItemTag, bool bCheckRingSlot, bool bCheckBackpack);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemTag` | Input | `const FGameplayTag&` | — |
| `bCheckRingSlot` | Input | `bool` | — |
| `bCheckBackpack` | Input | `bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-hasallitems"></a>
### HasAllItems

Header line 546 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool HasAllItems(const FGameplayTagContainer& itemTags, bool bCheckRingSlot, bool bCheckBackpack);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `itemTags` | Input | `const FGameplayTagContainer&` | — |
| `bCheckRingSlot` | Input | `bool` | — |
| `bCheckBackpack` | Input | `bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsupporterreg"></a>
### GetSupporterReg

Header line 549 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
AMIAAISupporterBase* GetSupporterReg() const;
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `AMIAAISupporterBase*` | [AMIAAISupporterBase](MIAAISupporterBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getropemontage"></a>
### GetRopeMontage

Header line 552 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
UAnimMontage* GetRopeMontage(const EMIAPlayerRopeMontageType& Type) const;
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Type` | Input | `const EMIAPlayerRopeMontageType&` | [EMIAPlayerRopeMontageType](EMIAPlayerRopeMontageType.md) |
| Return value | Output | `UAnimMontage*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getropeinteractinggimmick"></a>
### GetRopeInteractingGimmick

Header line 555 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
AMIAGimmickBase* GetRopeInteractingGimmick() const;
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `AMIAGimmickBase*` | [AMIAGimmickBase](MIAGimmickBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getropeactor"></a>
### GetRopeActor

Header line 558 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
AMIARopeBase* GetRopeActor() const;
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `AMIARopeBase*` | [AMIARopeBase](MIARopeBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmiscmontage"></a>
### GetMiscMontage

Header line 561 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
UAnimMontage* GetMiscMontage(const FGameplayTag& keyTag) const;
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `keyTag` | Input | `const FGameplayTag&` | — |
| Return value | Output | `UAnimMontage*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getlastinputmovevector"></a>
### GetLastInputMoveVector

Header line 564 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FVector GetLastInputMoveVector() const;
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getitemlistofkind"></a>
### GetItemListOfKind

Header line 567 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
TArray<FMIAListItem> GetItemListOfKind(const EItemKind InKind);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InKind` | Input | `const EItemKind` | [EItemKind](EItemKind.md) |
| Return value | Output | `TArray<FMIAListItem>` | [FMIAListItem](MIAListItem.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-gethasitemidnum"></a>
### GetHasItemIdNum

Header line 570 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetHasItemIdNum(int32 ItemId);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemId` | Input | `int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getgenericpurposeinteger"></a>
### GetGenericPurposeInteger

Header line 573 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetGenericPurposeInteger(int32 idx) const;
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `idx` | Input | `int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrentstumblemontage"></a>
### GetCurrentStumbleMontage

Header line 576 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
UAnimMontage* GetCurrentStumbleMontage() const;
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `UAnimMontage*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrentholdingitemputinfo"></a>
### GetCurrentHoldingItemPutInfo

Header line 579 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FMIAHoldingItemPutInfo GetCurrentHoldingItemPutInfo() const;
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FMIAHoldingItemPutInfo` | [FMIAHoldingItemPutInfo](MIAHoldingItemPutInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrentholdingitembuttonactioninfo"></a>
### GetCurrentHoldingItemButtonActionInfo

Header line 582 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FMIAHoldingItemButtonActionInfo GetCurrentHoldingItemButtonActionInfo() const;
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FMIAHoldingItemButtonActionInfo` | [FMIAHoldingItemButtonActionInfo](MIAHoldingItemButtonActionInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getclimbusingitemidleanim"></a>
### GetClimbUsingItemIdleAnim

Header line 585 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
UAnimSequence* GetClimbUsingItemIdleAnim(const FGameplayTag& ItemTag, const EMIAPlayerClimbType& Type) const;
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemTag` | Input | `const FGameplayTag&` | — |
| `Type` | Input | `const EMIAPlayerClimbType&` | [EMIAPlayerClimbType](EMIAPlayerClimbType.md) |
| Return value | Output | `UAnimSequence*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getclimbmoveblendspace"></a>
### GetClimbMoveBlendSpace

Header line 588 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
UBlendSpaceBase* GetClimbMoveBlendSpace(const FGameplayTag& ItemTag, const EMIAPlayerClimbType& Type) const;
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemTag` | Input | `const FGameplayTag&` | — |
| `Type` | Input | `const EMIAPlayerClimbType&` | [EMIAPlayerClimbType](EMIAPlayerClimbType.md) |
| Return value | Output | `UBlendSpaceBase*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcliffstaggerbackmontage"></a>
### GetCliffStaggerBackMontage

Header line 591 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
UAnimMontage* GetCliffStaggerBackMontage() const;
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `UAnimMontage*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getbackpackcomponent"></a>
### GetBackPackComponent

Header line 594 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
UMIABackPackComponent* GetBackPackComponent();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `UMIABackPackComponent*` | [UMIABackPackComponent](MIABackPackComponent.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-expandhasitemkind"></a>
### ExpandHasItemKind

Header line 597 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool ExpandHasItemKind(EItemKind itemKind, int32 InWork, bool bCheckRingSlot, bool bCheckBackpack);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `itemKind` | Input | `EItemKind` | [EItemKind](EItemKind.md) |
| `InWork` | Input | `int32` | — |
| `bCheckRingSlot` | Input | `bool` | — |
| `bCheckBackpack` | Input | `bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-decitembyid"></a>
### DecItemById

Header line 600 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void DecItemById(int32 ItemId, int32 Num);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemId` | Input | `int32` | — |
| `Num` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-debugsufferabysscurse"></a>
### DebugSufferAbyssCurse

Header line 603 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void DebugSufferAbyssCurse();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-debugincontinence"></a>
### DebugIncontinence

Header line 606 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void DebugIncontinence();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-debugchangeholdingitem"></a>
### DebugChangeHoldingItem

Header line 609 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable, Exec)
void DebugChangeHoldingItem(int32 ItemId);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemId` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-consumeitem"></a>
### ConsumeItem

Header line 612 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool ConsumeItem(int32 ItemId);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemId` | Input | `int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-checkstartgimmickinteractability"></a>
### CheckStartGimmickInteractAbility

Header line 615 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool CheckStartGimmickInteractAbility(EGimmickInput gimmickInput);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `gimmickInput` | Input | `EGimmickInput` | [EGimmickInput](EGimmickInput.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-checkropesetforropeclimb"></a>
### CheckRopeSetForRopeClimb

Header line 618 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool CheckRopeSetForRopeClimb();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-checkroperemove"></a>
### CheckRopeRemove

Header line 621 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool CheckRopeRemove();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-checkropeclimb"></a>
### CheckRopeClimb

Header line 624 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool CheckRopeClimb();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-checkhakenset"></a>
### CheckHakenSet

Header line 627 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool CheckHakenSet();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-checkfishing"></a>
### CheckFishing

Header line 630 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool CheckFishing();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-changeclothes"></a>
### ChangeClothes

Header line 633 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void ChangeClothes(bool bRoomwear);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bRoomwear` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-catchrope"></a>
### CatchRope

Header line 636 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void CatchRope();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canuserangedweapon"></a>
### CanUseRangedWeapon

Header line 639 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool CanUseRangedWeapon() const;
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canstatusactionmenushortcut"></a>
### CanStatusActionMenuShortcut

Header line 642 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool CanStatusActionMenuShortcut() const;
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canshowwallclimbingicon"></a>
### CanShowWallClimbingIcon

Header line 645 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool CanShowWallClimbingIcon() const;
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canevade"></a>
### CanEvade

Header line 648 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool CanEvade() const;
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canautoretrieverope"></a>
### CanAutoRetrieveRope

Header line 651 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool CanAutoRetrieveRope() const;
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canadditems"></a>
### CanAddItems

Header line 654 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool CanAddItems(const TArray<FMIAItem>& List);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `List` | Input | `const TArray<FMIAItem>&` | [FMIAItem](MIAItem.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canadditem"></a>
### CanAddItem

Header line 657 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool CanAddItem(const int32 ID, const int32 Num);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `Num` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canaddevenoneitem"></a>
### CanAddEvenOneItem

Header line 660 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool CanAddEvenOneItem(const TArray<FMIAItem>& List);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `List` | Input | `const TArray<FMIAItem>&` | [FMIAItem](MIAItem.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_spawnweaponbrokeneffect"></a>
### BP_SpawnWeaponBrokenEffect

Header line 663 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_SpawnWeaponBrokenEffect();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_showactionhelp"></a>
### BP_ShowActionHelp

Header line 666 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_ShowActionHelp();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onupdatelifegauge"></a>
### BP_OnUpdateLifeGauge

Header line 669 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnUpdateLifeGauge(float Life);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Life` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onstaminapenaltywarning"></a>
### BP_OnStaminaPenaltyWarning

Header line 672 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnStaminaPenaltyWarning();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onrecoveryhealth"></a>
### BP_OnRecoveryHealth

Header line 675 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnRecoveryHealth();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onpressedshortcutkey"></a>
### BP_OnPressedShortcutKey

Header line 678 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void BP_OnPressedShortcutKey(EMIAFlowEnum& OutPin, const EShortcutKey Key, bool bRightButton);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OutPin` | Output reference | `EMIAFlowEnum&` | [EMIAFlowEnum](EMIAFlowEnum.md) |
| `Key` | Input | `const EShortcutKey` | [EShortcutKey](EShortcutKey.md) |
| `bRightButton` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onplayerstartonwall"></a>
### BP_OnPlayerStartOnWall

Header line 681 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnPlayerStartOnWall();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onhydration"></a>
### BP_OnHydration

Header line 684 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnHydration();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_ondetrimentaleffectremove"></a>
### BP_OnDetrimentalEffectRemove

Header line 687 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnDetrimentalEffectRemove(const EAbnormalState State);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `State` | Input | `const EAbnormalState` | [EAbnormalState](EAbnormalState.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_ondetrimentaleffectadd"></a>
### BP_OnDetrimentalEffectAdd

Header line 690 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnDetrimentalEffectAdd(const EAbnormalState State);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `State` | Input | `const EAbnormalState` | [EAbnormalState](EAbnormalState.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onchangedskilllevel"></a>
### BP_OnChangedSkillLevel

Header line 693 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void BP_OnChangedSkillLevel(ESkillKind Kind);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `ESkillKind` | [ESkillKind](ESkillKind.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_hideactionhelp"></a>
### BP_HideActionHelp

Header line 696 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_HideActionHelp();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_getactionhelp"></a>
### BP_GetActionHelp

Header line 699 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
UPrimitiveComponent* BP_GetActionHelp();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `UPrimitiveComponent*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_checkinputtalkevent"></a>
### BP_CheckInputTalkEvent

Header line 702 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool BP_CheckInputTalkEvent();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_cancell2r3"></a>
### BP_CancelL2R3

Header line 705 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_CancelL2R3();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-assequencestart"></a>
### ASSequenceStart

Header line 708 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void ASSequenceStart();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-assequenceend"></a>
### ASSequenceEnd

Header line 711 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void ASSequenceEnd();
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-asresetlocationinfo"></a>
### ASResetLocationInfo

Header line 714 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void ASResetLocationInfo(const FVector Location);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Location` | Input | `const FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-asisbusy"></a>
### ASIsBusy

Header line 717 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool ASIsBusy(const bool bIsEvent, const bool bIsTutorial);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bIsEvent` | Input | `const bool` | — |
| `bIsTutorial` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-additems"></a>
### AddItems

Header line 720 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void AddItems(const TArray<FMIAItem>& List);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `List` | Input | `const TArray<FMIAItem>&` | [FMIAItem](MIAItem.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-additem"></a>
### AddItem

Header line 723 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void AddItem(const int32 ID, const int32 Num);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `Num` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addgenericpurposeinteger"></a>
### AddGenericPurposeInteger

Header line 726 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void AddGenericPurposeInteger(int32 idx, int32 Val);
```

**Target:** a live `AMIAPlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `idx` | Input | `int32` | — |
| `Val` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### ClimbWallComponent

Header line 82 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAClimbWallComponent* ClimbWallComponent;
```

Connected types: [UMIAClimbWallComponent](MIAClimbWallComponent.md).

### CliffStaggerBackComponent

Header line 85 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIACliffStaggerBackComponent* CliffStaggerBackComponent;
```

Connected types: [UMIACliffStaggerBackComponent](MIACliffStaggerBackComponent.md).

### ProjectileTrajectoryComponent

Header line 88 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAProjectileTrajectoryComponent* ProjectileTrajectoryComponent;
```

Connected types: [UMIAProjectileTrajectoryComponent](MIAProjectileTrajectoryComponent.md).

### BackpackComponent

Header line 91 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIABackPackComponent* BackpackComponent;
```

Connected types: [UMIABackPackComponent](MIABackPackComponent.md).

### BattleCutInCameraManager

Header line 94 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIABattleCutInCameraManager* BattleCutInCameraManager;
```

Connected types: [UMIABattleCutInCameraManager](MIABattleCutInCameraManager.md).

### CharaCollisionComponent

Header line 97 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIACharaCollisionComponent* CharaCollisionComponent;
```

Connected types: [UMIACharaCollisionComponent](MIACharaCollisionComponent.md).

### AdjustMoveToComponent

Header line 100 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAAdjustMoveToComponent* AdjustMoveToComponent;
```

Connected types: [UMIAAdjustMoveToComponent](MIAAdjustMoveToComponent.md).

### bPlayableCharacter

Header line 103 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bPlayableCharacter;
```

### InputMoveAxis

Header line 106 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector2D InputMoveAxis;
```

### RawInputMoveAxis

Header line 109 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector2D RawInputMoveAxis;
```

### InputTurnAxis

Header line 112 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector2D InputTurnAxis;
```

### InputMouseAxis

Header line 115 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector2D InputMouseAxis;
```

### BaseLookUpRate

Header line 118 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float BaseLookUpRate;
```

### BaseTurnRate

Header line 121 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float BaseTurnRate;
```

### RightLeverPower

Header line 124 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RightLeverPower;
```

### bLeftLeverUpDown

Header line 127 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bLeftLeverUpDown;
```

### bLeftLeverAxisByActorRotation

Header line 130 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bLeftLeverAxisByActorRotation;
```

### IsL2R3ButtonOn

Header line 133 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool IsL2R3ButtonOn;
```

### IsR3ButtonToggle

Header line 136 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool IsR3ButtonToggle;
```

### CrouchingCapsuleHalfHeight

Header line 139 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CrouchingCapsuleHalfHeight;
```

### FallDamageScale

Header line 142 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float FallDamageScale;
```

### FallDamageMinDist

Header line 145 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float FallDamageMinDist;
```

### RisingLoadDecreaseRate

Header line 148 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RisingLoadDecreaseRate;
```

### HardLinkMeshes

Header line 151 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<USkeletalMesh*> HardLinkMeshes;
```

### RegSettingInfoSetPath

Header line 154 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FSoftObjectPath RegSettingInfoSetPath;
```

### ClimbInfoSet

Header line 157 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPlayerClimbInfoSet* ClimbInfoSet;
```

Connected types: [UMIAPlayerClimbInfoSet](MIAPlayerClimbInfoSet.md).

### RopeInfoSet

Header line 160 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPlayerRopeInfoSet* RopeInfoSet;
```

Connected types: [UMIAPlayerRopeInfoSet](MIAPlayerRopeInfoSet.md).

### CliffStaggerBackInfoSet

Header line 163 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPlayerCliffStaggerBackInfoSet* CliffStaggerBackInfoSet;
```

Connected types: [UMIAPlayerCliffStaggerBackInfoSet](MIAPlayerCliffStaggerBackInfoSet.md).

### StumbleInfoSet

Header line 166 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPlayerStumbleInfoSet* StumbleInfoSet;
```

Connected types: [UMIAPlayerStumbleInfoSet](MIAPlayerStumbleInfoSet.md).

### AbyssCursingMontageInfoSet

Header line 169 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPlayerAbyssCursingMontageInfoSet* AbyssCursingMontageInfoSet;
```

Connected types: [UMIAPlayerAbyssCursingMontageInfoSet](MIAPlayerAbyssCursingMontageInfoSet.md).

### MiscMontageInfoSet

Header line 172 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPlayerMiscMontageInfoSet* MiscMontageInfoSet;
```

Connected types: [UMIAPlayerMiscMontageInfoSet](MIAPlayerMiscMontageInfoSet.md).

### DetrimentalEffectInfoSet

Header line 175 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPlayerDetrimentalEffectInfoSet* DetrimentalEffectInfoSet;
```

Connected types: [UMIAPlayerDetrimentalEffectInfoSet](MIAPlayerDetrimentalEffectInfoSet.md).

### AbyssCursingDurationTimeInfoSet

Header line 178 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPlayerAbyssCursingDurationTimeInfoSet* AbyssCursingDurationTimeInfoSet;
```

Connected types: [UMIAPlayerAbyssCursingDurationTimeInfoSet](MIAPlayerAbyssCursingDurationTimeInfoSet.md).

### VibrationInfoSet

Header line 181 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPlayerVibrationInfoSet* VibrationInfoSet;
```

Connected types: [UMIAPlayerVibrationInfoSet](MIAPlayerVibrationInfoSet.md).

### DetrimentalEffectManager

Header line 184 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAAbnormalState* DetrimentalEffectManager;
```

Connected types: [UMIAAbnormalState](MIAAbnormalState.md).

### OnDetrimentalEffectAddDelegate

Header line 187 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayerDetrimentalEffectDelegate OnDetrimentalEffectAddDelegate;
```

Connected types: [FMIAPlayerDetrimentalEffectDelegate](MIAPlayerDetrimentalEffectDelegateDelegate.md).

### OnDetrimentalEffectRemoveDelegate

Header line 190 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayerDetrimentalEffectDelegate OnDetrimentalEffectRemoveDelegate;
```

Connected types: [FMIAPlayerDetrimentalEffectDelegate](MIAPlayerDetrimentalEffectDelegateDelegate.md).

### OnOpenedRingMenuDelegate

Header line 193 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayerVoidDelegate OnOpenedRingMenuDelegate;
```

Connected types: [FMIAPlayerVoidDelegate](MIAPlayerVoidDelegateDelegate.md).

### OnClosedRingMenuDelegate

Header line 196 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayerVoidDelegate OnClosedRingMenuDelegate;
```

Connected types: [FMIAPlayerVoidDelegate](MIAPlayerVoidDelegateDelegate.md).

### OnClosedOptionMenuDelegate

Header line 199 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayerVoidDelegate OnClosedOptionMenuDelegate;
```

Connected types: [FMIAPlayerVoidDelegate](MIAPlayerVoidDelegateDelegate.md).

### OnAbyssCursedDelegate

Header line 202 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayerVoidDelegate OnAbyssCursedDelegate;
```

Connected types: [FMIAPlayerVoidDelegate](MIAPlayerVoidDelegateDelegate.md).

### OnStaminaPenaltyBeginDelegate

Header line 205 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayerVoidDelegate OnStaminaPenaltyBeginDelegate;
```

Connected types: [FMIAPlayerVoidDelegate](MIAPlayerVoidDelegateDelegate.md).

### OnStaminaPenaltyEndDelegate

Header line 208 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayerVoidDelegate OnStaminaPenaltyEndDelegate;
```

Connected types: [FMIAPlayerVoidDelegate](MIAPlayerVoidDelegateDelegate.md).

### OnApplyLoadData

Header line 211 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayerVoidDelegate OnApplyLoadData;
```

Connected types: [FMIAPlayerVoidDelegate](MIAPlayerVoidDelegateDelegate.md).

### OnWeaponBrokenDelegate

Header line 214 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayerVoidDelegate OnWeaponBrokenDelegate;
```

Connected types: [FMIAPlayerVoidDelegate](MIAPlayerVoidDelegateDelegate.md).

### OnSkillStateChangedDelegate

Header line 217 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayerSkillStateChangedDelegate OnSkillStateChangedDelegate;
```

Connected types: [FMIAPlayerSkillStateChangedDelegate](MIAPlayerSkillStateChangedDelegateDelegate.md).

### OnClosedDebugMenuDelegate

Header line 220 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayerVoidDelegate OnClosedDebugMenuDelegate;
```

Connected types: [FMIAPlayerVoidDelegate](MIAPlayerVoidDelegateDelegate.md).

### OnCompletedGeneratePartsMeshDelegate

Header line 223 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayerVoidDelegate OnCompletedGeneratePartsMeshDelegate;
```

Connected types: [FMIAPlayerVoidDelegate](MIAPlayerVoidDelegateDelegate.md).

### StatusManager

Header line 226 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIACharacterStatus* StatusManager;
```

Connected types: [UMIACharacterStatus](MIACharacterStatus.md).

### GenericPartsMeshSourceDataSet

Header line 229 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPartsMeshSourceDataSet* GenericPartsMeshSourceDataSet;
```

Connected types: [UMIAPartsMeshSourceDataSet](MIAPartsMeshSourceDataSet.md).

### NamedPartsMeshSourceDataSet

Header line 232 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPartsMeshSourceDataSet* NamedPartsMeshSourceDataSet;
```

Connected types: [UMIAPartsMeshSourceDataSet](MIAPartsMeshSourceDataSet.md).

### RangedWeaponAbilityInfoSet

Header line 235 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPlayerRangedWeaponAbilityInfoSet* RangedWeaponAbilityInfoSet;
```

Connected types: [UMIAPlayerRangedWeaponAbilityInfoSet](MIAPlayerRangedWeaponAbilityInfoSet.md).

### StaminaParamSet

Header line 238 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPlayerStaminaParamSet* StaminaParamSet;
```

Connected types: [UMIAPlayerStaminaParamSet](MIAPlayerStaminaParamSet.md).

### CurrentL2R3AbilitiesTag

Header line 241 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayTag CurrentL2R3AbilitiesTag;
```

### LaunchParam

Header line 244 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIALaunchParam LaunchParam;
```

Connected types: [FMIALaunchParam](MIALaunchParam.md).

### GenericPurposLocation

Header line 247 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector GenericPurposLocation;
```

### GenericPurposRotation

Header line 250 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator GenericPurposRotation;
```

### GenericPurposVector

Header line 253 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector GenericPurposVector;
```

### GenericPurposIntegers

Header line 256 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<int32> GenericPurposIntegers;
```

### RopeActorClass

Header line 259 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<AActor> RopeActorClass;
```

### RopeSwingHelper

Header line 262 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIARopeSwingHelper* RopeSwingHelper;
```

Connected types: [AMIARopeSwingHelper](MIARopeSwingHelper.md).

### BattleCutInCameraParamSet

Header line 265 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIABattleCutInCameraParamSet* BattleCutInCameraParamSet;
```

Connected types: [UMIABattleCutInCameraParamSet](MIABattleCutInCameraParamSet.md).

### BoringTimerRateMin

Header line 268 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float BoringTimerRateMin;
```

### BoringTimerRateMax

Header line 271 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float BoringTimerRateMax;
```

### ButtonPressTwiceInterval

Header line 274 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ButtonPressTwiceInterval;
```

### ButtonLongPressTime

Header line 277 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ButtonLongPressTime;
```

### CameraXAxisSensitivityScaleMin

Header line 280 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CameraXAxisSensitivityScaleMin;
```

### CameraXAxisSensitivityScaleMax

Header line 283 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CameraXAxisSensitivityScaleMax;
```

### CameraYAxisSensitivityScaleMin

Header line 286 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CameraYAxisSensitivityScaleMin;
```

### CameraYAxisSensitivityScaleMax

Header line 289 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CameraYAxisSensitivityScaleMax;
```

### MouseSensitivityScaleMin

Header line 292 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MouseSensitivityScaleMin;
```

### MouseSensitivityScaleMax

Header line 295 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MouseSensitivityScaleMax;
```

### BackpackItemId

Header line 298 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 BackpackItemId;
```

### SpawnType

Header line 301 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMIAPlayerSpawnType SpawnType;
```

Connected types: [EMIAPlayerSpawnType](EMIAPlayerSpawnType.md).

### CannotAddItemReason

Header line 304 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 CannotAddItemReason;
```

### bMontageCancelByJump

Header line 308 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bMontageCancelByJump;
```

### bMontageCancelByAttack

Header line 311 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bMontageCancelByAttack;
```

### bMontageCancelByLever

Header line 314 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bMontageCancelByLever;
```

### bMontageCancelByCombo

Header line 317 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bMontageCancelByCombo;
```

### MontageCancelBlendOutTime

Header line 320 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MontageCancelBlendOutTime;
```

### LastStandingLocation

Header line 323 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector LastStandingLocation;
```

### IsOffLedge

Header line 326 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool IsOffLedge;
```

### EquipHoldingItemGAClass

Header line 329 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> EquipHoldingItemGAClass;
```

### FishingGAClass

Header line 332 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> FishingGAClass;
```

### EvadeGAClass

Header line 335 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> EvadeGAClass;
```

### JumpLoopGAClass

Header line 338 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> JumpLoopGAClass;
```

### ClimbWallGAClass

Header line 341 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> ClimbWallGAClass;
```

### ClimbWallMantleDownGAClass

Header line 344 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> ClimbWallMantleDownGAClass;
```

### ClimbWallAttackGAClass

Header line 347 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> ClimbWallAttackGAClass;
```

### RopeAttackGAClass

Header line 350 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> RopeAttackGAClass;
```

### ComboAttackGAClass

Header line 353 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> ComboAttackGAClass;
```

### SlidingGAClass

Header line 356 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> SlidingGAClass;
```

### LightGAClass

Header line 359 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> LightGAClass;
```

### LockOnGAClass

Header line 362 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> LockOnGAClass;
```

### BoringGAClass

Header line 365 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> BoringGAClass;
```

### AbyssCurseGAClass

Header line 368 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> AbyssCurseGAClass;
```

### MontageCancelMontage

Header line 371 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TWeakObjectPtr<UAnimMontage> MontageCancelMontage;
```

### RopeInteractingGimmick

Header line 374 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TWeakObjectPtr<AMIAGimmickBase> RopeInteractingGimmick;
```

Connected types: [AMIAGimmickBase](MIAGimmickBase.md).

### RefFishingAreaActor

Header line 377 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TWeakObjectPtr<AMIAFishingArea> RefFishingAreaActor;
```

Connected types: [AMIAFishingArea](MIAFishingArea.md).

### RefSupporterReg

Header line 380 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TWeakObjectPtr<AMIACharacterBase> RefSupporterReg;
```

Connected types: [AMIACharacterBase](MIACharacterBase.md).

### GimmickInteraction

Header line 383 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAGimmickInteractionComponent* GimmickInteraction;
```

Connected types: [UMIAGimmickInteractionComponent](MIAGimmickInteractionComponent.md).

### RopeActor

Header line 386 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIARopeBase* RopeActor;
```

Connected types: [AMIARopeBase](MIARopeBase.md).

### CurrentMontageCancel

Header line 389 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TWeakObjectPtr<UMIAANS_MontageCancel> CurrentMontageCancel;
```

Connected types: [UMIAANS_MontageCancel](MIAANS_MontageCancel.md).

### ActiveCrawlAreas

Header line 392 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
TArray<UObject*> ActiveCrawlAreas;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGA_PlayerBase](MIAGA_PlayerBase.md) | property | `RefPlayer` |
| [UMIAGA_RegRopeBase](MIAGA_RegRopeBase.md) | property | `RefPlayer` |
| [UMIAGA_RegRope_ActionBase](MIAGA_RegRope_ActionBase.md) | property | `RefPlayer` |
