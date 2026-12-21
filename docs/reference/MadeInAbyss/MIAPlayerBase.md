# AMIAPlayerBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Player-character base for movement, inventory, equipment, survival, and world interactions.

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


<!-- auto-summary:methods:UpdateAbyssCurseDuration -->

> **Summary.** Whistle selects one of five arrays.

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


<!-- auto-summary:methods:StopGimmickInteraction -->

> **Summary.** Stops gimmick interaction.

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


<!-- auto-summary:methods:StartPlay -->

> **Summary.** Appends each Gimmick-tagged actor accepting Any to the additional interaction list.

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


<!-- auto-summary:methods:SetupRope -->

> **Summary.** Records planted rope item, map, anchor, and Abyss time, then starts its rope visual.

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


<!-- auto-summary:methods:SetRopeInteractingGimmick -->

> **Summary.** Sets or updates rope interacting gimmick.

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


<!-- auto-summary:methods:SetGenericPurposeInteger -->

> **Summary.** Writes an existing slot.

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


<!-- auto-summary:methods:ResetTPSCamrera -->

> **Summary.** The empty camera tag selects FollowCameraParam.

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


<!-- auto-summary:methods:RemoveRope -->

> **Summary.** Releases an immediately caught rope before cleanup.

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


<!-- auto-summary:methods:ReleaseRope -->

> **Summary.** Releases rope.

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


<!-- auto-summary:methods:RecoveryByItemId -->

> **Summary.** The preview infers the prior near-death latch from health and NearDeathRate.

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


<!-- auto-summary:methods:RecoveryByCurrentHoldingItem -->

> **Summary.** The selected item interface resolves to GetSelectWeapon on the player class.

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


<!-- auto-summary:methods:OnWetPants -->

> **Summary.** The set path tail-calls TryActivateAbilityByTag.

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


<!-- auto-summary:methods:OnUpdateLifeGauge -->

> **Summary.** Handles the update life gauge event.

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


<!-- auto-summary:methods:OnTriggeredRisingLoad -->

> **Summary.** The false branch sends Event.End carrying State.AbyssCursing and magnitude 0.75.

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


<!-- auto-summary:methods:OnStarving -->

> **Summary.** Records the stamina sample on the initial starving transition.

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


<!-- auto-summary:methods:OnStartTutorial -->

> **Summary.** Updates the tutorial latch and calls the shared pause-menu recovery path.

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


<!-- auto-summary:methods:OnSignOfRisingLoad -->

> **Summary.** Handles the sign of rising load event.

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


<!-- auto-summary:methods:OnSetSettingIndex -->

> **Summary.** Cancels active ranged reloads and starts the reload ability for a changed ammunition selection.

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


<!-- auto-summary:methods:OnRopeClimbStart -->

> **Summary.** Handles the rope climb start event.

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


<!-- auto-summary:methods:OnRopeClimbEnd -->

> **Summary.** Handles the rope climb end event.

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


<!-- auto-summary:methods:OnRemovedSkill -->

> **Summary.** Handles the removed skill event.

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


<!-- auto-summary:methods:OnReleasedSkill -->

> **Summary.** Skill IDs 46 through 54 recompute backpack tiers 3801 through 3803.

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


<!-- auto-summary:methods:OnLevelLoaded -->

> **Summary.** Implements the player default of OnTakeBackpack(0, true) outside Orth and Reg mode.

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


<!-- auto-summary:methods:OnEnterCliffEdge -->

> **Summary.** Handles the enter cliff edge event.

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


<!-- auto-summary:methods:OnEndTutorial -->

> **Summary.** Only a currently opening ring menu triggers the controller close and closed delegate.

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


<!-- auto-summary:methods:OnDetrimentalEffectChangeState -->

> **Summary.** Process injuries, poisons and numbness in native order.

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


<!-- auto-summary:methods:OnDetachedHoldingItem -->

> **Summary.** Handles the detached holding item event.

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


<!-- auto-summary:methods:OnDeleteParty -->

> **Summary.** Only supporter CharaID values 20 through 29 affect the cached weak reference.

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


<!-- auto-summary:methods:OnDeepWaterSurfaceOut -->

> **Summary.** Clears only the water offset added by the paired entry preview.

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


<!-- auto-summary:methods:OnDeepWaterSurfaceIn -->

> **Summary.** Adjusts the camera spring-arm target offset when the player enters deep water.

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


<!-- auto-summary:methods:OnCompletedGeneratePartsMesh -->

> **Summary.** Refreshes gender-specific layered blends.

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


<!-- auto-summary:methods:OnClosedDebugMenu -->

> **Summary.** Replays both delegates and the pause item reconciliation.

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


<!-- auto-summary:methods:OnAttachedHoldingItem -->

> **Summary.** Handles the attached holding item event.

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


<!-- auto-summary:methods:OnAilmentChangeState -->

> **Summary.** The fatigue motion returns without modifying the three constructor-initialized tags.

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


<!-- auto-summary:methods:OnAddParty -->

> **Summary.** Only supporter CharaID values 20 through 29 affect the cached weak reference.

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


<!-- auto-summary:methods:MontageCancel_MontageStop -->

> **Summary.** Performs montage cancel montage stop using supplied game state.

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


<!-- auto-summary:methods:IsWearingRoomwear -->

> **Summary.** Returns whether the modular character currently wears roomwear.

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


<!-- auto-summary:methods:IsSetupRope -->

> **Summary.** Vines require a rope attachment.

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


<!-- auto-summary:methods:IsRopeInteractingGimmickRopeVine -->

> **Summary.** Reports whether rope interacting gimmick rope vine is true.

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


<!-- auto-summary:methods:IsRopeInteractingGimmick -->

> **Summary.** The shipping method ignores CheckGimmick and checks the weak reference alone.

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


<!-- auto-summary:methods:IsInSafeHouse -->

> **Summary.** Checks whether it is in safe house.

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


<!-- auto-summary:methods:InterpCapsuleRadius -->

> **Summary.** Advances on a 50 ms timer.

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


<!-- auto-summary:methods:HydrationByCurrentHoldingItem -->

> **Summary.** Fires the hydration event only with status and a current held actor.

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


<!-- auto-summary:methods:HasRope -->

> **Summary.** Reports whether rope is present or available.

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


<!-- auto-summary:methods:HasItemKind -->

> **Summary.** Reports whether item kind is present or available.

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


<!-- auto-summary:methods:HasItemId -->

> **Summary.** Checks whether it has item id.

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


<!-- auto-summary:methods:HasItem -->

> **Summary.** Four named device tags map to item kinds.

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


<!-- auto-summary:methods:HasAllItems -->

> **Summary.** A failed individual check returns immediately.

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


<!-- auto-summary:methods:GetSupporterReg -->

> **Summary.** Returns supporter reg data or state.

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


<!-- auto-summary:methods:GetRopeMontage -->

> **Summary.** The twelve jump-table entries address the montage fields in enum order.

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


<!-- auto-summary:methods:GetRopeInteractingGimmick -->

> **Summary.** Returns rope interacting gimmick data or state.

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


<!-- auto-summary:methods:GetRopeActor -->

> **Summary.** Returns rope actor data or state.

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


<!-- auto-summary:methods:GetMiscMontage -->

> **Summary.** Returns misc montage data or state.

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


<!-- auto-summary:methods:GetLastInputMoveVector -->

> **Summary.** Returns last input move vector.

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


<!-- auto-summary:methods:GetItemListOfKind -->

> **Summary.** Returns matching available items sorted by weight, storage type, and slot index.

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


<!-- auto-summary:methods:GetHasItemIdNum -->

> **Summary.** Returns available item quantity after subtracting equipped-item reservations.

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


<!-- auto-summary:methods:GetGenericPurposeInteger -->

> **Summary.** Returns generic purpose integer.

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


<!-- auto-summary:methods:GetCurrentStumbleMontage -->

> **Summary.** Applies at most one SimilarTag translation before selecting Normal.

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


<!-- auto-summary:methods:GetCurrentHoldingItemPutInfo -->

> **Summary.** Uses the existing equipped item snapshot.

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


<!-- auto-summary:methods:GetCurrentHoldingItemButtonActionInfo -->

> **Summary.** Uses the existing equipped item snapshot.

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


<!-- auto-summary:methods:GetClimbUsingItemIdleAnim -->

> **Summary.** Only rope and airborne rope supply the item idle animation.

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


<!-- auto-summary:methods:GetClimbMoveBlendSpace -->

> **Summary.** Finds a climb animation blend space by item tag, parent tag, and climb type.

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


<!-- auto-summary:methods:GetCliffStaggerBackMontage -->

> **Summary.** An absent holding tag uses the first occupied map entry.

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


<!-- auto-summary:methods:GetBackPackComponent -->

> **Summary.** Returns backpack component.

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


<!-- auto-summary:methods:ExpandHasItemKind -->

> **Summary.** Work filters only the bag branch.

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


<!-- auto-summary:methods:DecItemById -->

> **Summary.** Handles dec item by id.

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


<!-- auto-summary:methods:DebugSufferAbyssCurse -->

> **Summary.** Performs debug suffer abyss curse using supplied game state.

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


<!-- auto-summary:methods:DebugIncontinence -->

> **Summary.** Performs debug incontinence using supplied game state.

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


<!-- auto-summary:methods:DebugChangeHoldingItem -->

> **Summary.** Performs debug change holding item using supplied game state.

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


<!-- auto-summary:methods:ConsumeItem -->

> **Summary.** Handles consume item.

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


<!-- auto-summary:methods:CheckStartGimmickInteractAbility -->

> **Summary.** Tries registered gimmick-interaction abilities in order and stops after one succeeds.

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


<!-- auto-summary:methods:CheckRopeSetForRopeClimb -->

> **Summary.** Checks rope set for rope climb against current state.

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


<!-- auto-summary:methods:CheckRopeRemove -->

> **Summary.** Checks rope remove against current state.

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


<!-- auto-summary:methods:CheckRopeClimb -->

> **Summary.** An installed rope bypasses the Hello-mode and supporter checks.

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


<!-- auto-summary:methods:CheckHakenSet -->

> **Summary.** Checks haken set against current state.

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


<!-- auto-summary:methods:CheckFishing -->

> **Summary.** Only the ring is checked for a rod.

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


<!-- auto-summary:methods:ChangeClothes -->

> **Summary.** Changes clothes.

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


<!-- auto-summary:methods:CatchRope -->

> **Summary.** Replays the catch flag, cable visibility and dummy rope callback.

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


<!-- auto-summary:methods:CanUseRangedWeapon -->

> **Summary.** Checks the held ranged weapon and selected ammunition before allowing use.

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


<!-- auto-summary:methods:CanStatusActionMenuShortcut -->

> **Summary.** Checks whether status action menu shortcut is allowed.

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


<!-- auto-summary:methods:CanShowWallClimbingIcon -->

> **Summary.** Checks whether show wall climbing icon is allowed.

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


<!-- auto-summary:methods:CanEvade -->

> **Summary.** The five initial blockers come from the player constructor.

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


<!-- auto-summary:methods:CanAutoRetrieveRope -->

> **Summary.** Checks whether auto retrieve rope is allowed.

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


<!-- auto-summary:methods:CanAddItems -->

> **Summary.** Checks whether it can add items.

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


<!-- auto-summary:methods:CanAddItem -->

> **Summary.** The single-item test uses MakeMIAItem and the same non-mutating list helper as CanAddItems.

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


<!-- auto-summary:methods:CanAddEvenOneItem -->

> **Summary.** Always reports that at least one item can be added.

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


<!-- auto-summary:methods:BP_SpawnWeaponBrokenEffect -->

> **Summary.** Performs Blueprint spawn weapon broken effect using supplied game state.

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


<!-- auto-summary:methods:BP_ShowActionHelp -->

> **Summary.** Performs Blueprint show action help using supplied game state.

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


<!-- auto-summary:methods:BP_OnUpdateLifeGauge -->

> **Summary.** Performs Blueprint on update life gauge using supplied game state.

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


<!-- auto-summary:methods:BP_OnStaminaPenaltyWarning -->

> **Summary.** Performs Blueprint on stamina penalty warning using supplied game state.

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


<!-- auto-summary:methods:BP_OnRecoveryHealth -->

> **Summary.** Performs Blueprint on recovery health using supplied game state.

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


<!-- auto-summary:methods:BP_OnPressedShortcutKey -->

> **Summary.** The registered shortcut availability leaf returns false in this build.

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


<!-- auto-summary:methods:BP_OnPlayerStartOnWall -->

> **Summary.** Performs Blueprint on player start on wall using supplied game state.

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


<!-- auto-summary:methods:BP_OnHydration -->

> **Summary.** Performs Blueprint on hydration using supplied game state.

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


<!-- auto-summary:methods:BP_OnDetrimentalEffectRemove -->

> **Summary.** Performs Blueprint on detrimental effect remove using supplied game state.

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


<!-- auto-summary:methods:BP_OnDetrimentalEffectAdd -->

> **Summary.** Performs Blueprint on detrimental effect add using supplied game state.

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


<!-- auto-summary:methods:BP_OnChangedSkillLevel -->

> **Summary.** Performs Blueprint on changed skill level using supplied game state.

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


<!-- auto-summary:methods:BP_HideActionHelp -->

> **Summary.** Performs Blueprint hide action help using supplied game state.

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


<!-- auto-summary:methods:BP_GetActionHelp -->

> **Summary.** Performs Blueprint get action help using supplied game state.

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


<!-- auto-summary:methods:BP_CheckInputTalkEvent -->

> **Summary.** Performs Blueprint check input talk event using supplied game state.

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


<!-- auto-summary:methods:BP_CancelL2R3 -->

> **Summary.** Performs Blueprint cancel l2 r3 using supplied game state.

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


<!-- auto-summary:methods:ASSequenceStart -->

> **Summary.** The forwarding thunk resolves the OnSequenceStart interface event.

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


<!-- auto-summary:methods:ASSequenceEnd -->

> **Summary.** The forwarding thunk resolves the OnSequenceEnd interface event.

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


<!-- auto-summary:methods:ASResetLocationInfo -->

> **Summary.** Resets saved location bookkeeping without moving the actor or restoring health.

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


<!-- auto-summary:methods:ASIsBusy -->

> **Summary.** Handles as is busy.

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


<!-- auto-summary:methods:AddItems -->

> **Summary.** Adds items.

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


<!-- auto-summary:methods:AddItem -->

> **Summary.** Adds item.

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


<!-- auto-summary:methods:AddGenericPurposeInteger -->

> **Summary.** Writes an existing slot.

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


<!-- auto-summary:fields:ClimbWallComponent -->

> **Summary.** Reference to the climb wall component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAClimbWallComponent* ClimbWallComponent;
```

Connected types: [UMIAClimbWallComponent](MIAClimbWallComponent.md).

### CliffStaggerBackComponent


<!-- auto-summary:fields:CliffStaggerBackComponent -->

> **Summary.** Reference to the cliff stagger back component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIACliffStaggerBackComponent* CliffStaggerBackComponent;
```

Connected types: [UMIACliffStaggerBackComponent](MIACliffStaggerBackComponent.md).

### ProjectileTrajectoryComponent


<!-- auto-summary:fields:ProjectileTrajectoryComponent -->

> **Summary.** Reference to the projectile trajectory component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAProjectileTrajectoryComponent* ProjectileTrajectoryComponent;
```

Connected types: [UMIAProjectileTrajectoryComponent](MIAProjectileTrajectoryComponent.md).

### BackpackComponent


<!-- auto-summary:fields:BackpackComponent -->

> **Summary.** Reference to the backpack component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIABackPackComponent* BackpackComponent;
```

Connected types: [UMIABackPackComponent](MIABackPackComponent.md).

### BattleCutInCameraManager


<!-- auto-summary:fields:BattleCutInCameraManager -->

> **Summary.** Reference to the battle cut in camera manager object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIABattleCutInCameraManager* BattleCutInCameraManager;
```

Connected types: [UMIABattleCutInCameraManager](MIABattleCutInCameraManager.md).

### CharaCollisionComponent


<!-- auto-summary:fields:CharaCollisionComponent -->

> **Summary.** Reference to the chara collision component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIACharaCollisionComponent* CharaCollisionComponent;
```

Connected types: [UMIACharaCollisionComponent](MIACharaCollisionComponent.md).

### AdjustMoveToComponent


<!-- auto-summary:fields:AdjustMoveToComponent -->

> **Summary.** Reference to the adjust move to component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAAdjustMoveToComponent* AdjustMoveToComponent;
```

Connected types: [UMIAAdjustMoveToComponent](MIAAdjustMoveToComponent.md).

### bPlayableCharacter


<!-- auto-summary:fields:bPlayableCharacter -->

> **Summary.** Boolean flag for playable character.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bPlayableCharacter;
```

### InputMoveAxis


<!-- auto-summary:fields:InputMoveAxis -->

> **Summary.** Vector value for input move axis.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector2D InputMoveAxis;
```

### RawInputMoveAxis


<!-- auto-summary:fields:RawInputMoveAxis -->

> **Summary.** Vector value for raw input move axis.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector2D RawInputMoveAxis;
```

### InputTurnAxis


<!-- auto-summary:fields:InputTurnAxis -->

> **Summary.** Vector value for input turn axis.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector2D InputTurnAxis;
```

### InputMouseAxis


<!-- auto-summary:fields:InputMouseAxis -->

> **Summary.** Vector value for input mouse axis.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector2D InputMouseAxis;
```

### BaseLookUpRate


<!-- auto-summary:fields:BaseLookUpRate -->

> **Summary.** Rate or multiplier for base look up rate.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float BaseLookUpRate;
```

### BaseTurnRate


<!-- auto-summary:fields:BaseTurnRate -->

> **Summary.** Rate or multiplier for base turn rate.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float BaseTurnRate;
```

### RightLeverPower


<!-- auto-summary:fields:RightLeverPower -->

> **Summary.** Numeric value for right lever power.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RightLeverPower;
```

### bLeftLeverUpDown


<!-- auto-summary:fields:bLeftLeverUpDown -->

> **Summary.** Boolean flag for left lever up down.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bLeftLeverUpDown;
```

### bLeftLeverAxisByActorRotation


<!-- auto-summary:fields:bLeftLeverAxisByActorRotation -->

> **Summary.** Boolean flag for left lever axis by actor rotation.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bLeftLeverAxisByActorRotation;
```

### IsL2R3ButtonOn


<!-- auto-summary:fields:IsL2R3ButtonOn -->

> **Summary.** Boolean value for is l2 r3 button on.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool IsL2R3ButtonOn;
```

### IsR3ButtonToggle


<!-- auto-summary:fields:IsR3ButtonToggle -->

> **Summary.** Boolean value for is r3 button toggle.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool IsR3ButtonToggle;
```

### CrouchingCapsuleHalfHeight


<!-- auto-summary:fields:CrouchingCapsuleHalfHeight -->

> **Summary.** Spatial limit or size for crouching capsule half height.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CrouchingCapsuleHalfHeight;
```

### FallDamageScale


<!-- auto-summary:fields:FallDamageScale -->

> **Summary.** Rate or multiplier for fall damage scale.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float FallDamageScale;
```

### FallDamageMinDist


<!-- auto-summary:fields:FallDamageMinDist -->

> **Summary.** Numeric value for fall damage min dist.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float FallDamageMinDist;
```

### RisingLoadDecreaseRate


<!-- auto-summary:fields:RisingLoadDecreaseRate -->

> **Summary.** Rate or multiplier for rising load decrease rate.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RisingLoadDecreaseRate;
```

### HardLinkMeshes


<!-- auto-summary:fields:HardLinkMeshes -->

> **Summary.** Collection of hard link meshes values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<USkeletalMesh*> HardLinkMeshes;
```

### RegSettingInfoSetPath


<!-- auto-summary:fields:RegSettingInfoSetPath -->

> **Summary.** Stored reg setting information set path value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FSoftObjectPath RegSettingInfoSetPath;
```

### ClimbInfoSet


<!-- auto-summary:fields:ClimbInfoSet -->

> **Summary.** Reference to the climb information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPlayerClimbInfoSet* ClimbInfoSet;
```

Connected types: [UMIAPlayerClimbInfoSet](MIAPlayerClimbInfoSet.md).

### RopeInfoSet


<!-- auto-summary:fields:RopeInfoSet -->

> **Summary.** Reference to the rope information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPlayerRopeInfoSet* RopeInfoSet;
```

Connected types: [UMIAPlayerRopeInfoSet](MIAPlayerRopeInfoSet.md).

### CliffStaggerBackInfoSet


<!-- auto-summary:fields:CliffStaggerBackInfoSet -->

> **Summary.** Reference to the cliff stagger back information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPlayerCliffStaggerBackInfoSet* CliffStaggerBackInfoSet;
```

Connected types: [UMIAPlayerCliffStaggerBackInfoSet](MIAPlayerCliffStaggerBackInfoSet.md).

### StumbleInfoSet


<!-- auto-summary:fields:StumbleInfoSet -->

> **Summary.** Reference to the stumble information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPlayerStumbleInfoSet* StumbleInfoSet;
```

Connected types: [UMIAPlayerStumbleInfoSet](MIAPlayerStumbleInfoSet.md).

### AbyssCursingMontageInfoSet


<!-- auto-summary:fields:AbyssCursingMontageInfoSet -->

> **Summary.** Reference to the abyss cursing montage information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPlayerAbyssCursingMontageInfoSet* AbyssCursingMontageInfoSet;
```

Connected types: [UMIAPlayerAbyssCursingMontageInfoSet](MIAPlayerAbyssCursingMontageInfoSet.md).

### MiscMontageInfoSet


<!-- auto-summary:fields:MiscMontageInfoSet -->

> **Summary.** Reference to the misc montage information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPlayerMiscMontageInfoSet* MiscMontageInfoSet;
```

Connected types: [UMIAPlayerMiscMontageInfoSet](MIAPlayerMiscMontageInfoSet.md).

### DetrimentalEffectInfoSet


<!-- auto-summary:fields:DetrimentalEffectInfoSet -->

> **Summary.** Reference to the detrimental effect information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPlayerDetrimentalEffectInfoSet* DetrimentalEffectInfoSet;
```

Connected types: [UMIAPlayerDetrimentalEffectInfoSet](MIAPlayerDetrimentalEffectInfoSet.md).

### AbyssCursingDurationTimeInfoSet


<!-- auto-summary:fields:AbyssCursingDurationTimeInfoSet -->

> **Summary.** Reference to the abyss cursing duration time information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPlayerAbyssCursingDurationTimeInfoSet* AbyssCursingDurationTimeInfoSet;
```

Connected types: [UMIAPlayerAbyssCursingDurationTimeInfoSet](MIAPlayerAbyssCursingDurationTimeInfoSet.md).

### VibrationInfoSet


<!-- auto-summary:fields:VibrationInfoSet -->

> **Summary.** Reference to the vibration information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPlayerVibrationInfoSet* VibrationInfoSet;
```

Connected types: [UMIAPlayerVibrationInfoSet](MIAPlayerVibrationInfoSet.md).

### DetrimentalEffectManager


<!-- auto-summary:fields:DetrimentalEffectManager -->

> **Summary.** Reference to the detrimental effect manager object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAAbnormalState* DetrimentalEffectManager;
```

Connected types: [UMIAAbnormalState](MIAAbnormalState.md).

### OnDetrimentalEffectAddDelegate


<!-- auto-summary:fields:OnDetrimentalEffectAddDelegate -->

> **Summary.** Callback invoked when detrimental effect add delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayerDetrimentalEffectDelegate OnDetrimentalEffectAddDelegate;
```

Connected types: [FMIAPlayerDetrimentalEffectDelegate](MIAPlayerDetrimentalEffectDelegateDelegate.md).

### OnDetrimentalEffectRemoveDelegate


<!-- auto-summary:fields:OnDetrimentalEffectRemoveDelegate -->

> **Summary.** Callback invoked when detrimental effect remove delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayerDetrimentalEffectDelegate OnDetrimentalEffectRemoveDelegate;
```

Connected types: [FMIAPlayerDetrimentalEffectDelegate](MIAPlayerDetrimentalEffectDelegateDelegate.md).

### OnOpenedRingMenuDelegate


<!-- auto-summary:fields:OnOpenedRingMenuDelegate -->

> **Summary.** Callback invoked when opened ring menu delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayerVoidDelegate OnOpenedRingMenuDelegate;
```

Connected types: [FMIAPlayerVoidDelegate](MIAPlayerVoidDelegateDelegate.md).

### OnClosedRingMenuDelegate


<!-- auto-summary:fields:OnClosedRingMenuDelegate -->

> **Summary.** Callback invoked when closed ring menu delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayerVoidDelegate OnClosedRingMenuDelegate;
```

Connected types: [FMIAPlayerVoidDelegate](MIAPlayerVoidDelegateDelegate.md).

### OnClosedOptionMenuDelegate


<!-- auto-summary:fields:OnClosedOptionMenuDelegate -->

> **Summary.** Callback invoked when closed option menu delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayerVoidDelegate OnClosedOptionMenuDelegate;
```

Connected types: [FMIAPlayerVoidDelegate](MIAPlayerVoidDelegateDelegate.md).

### OnAbyssCursedDelegate


<!-- auto-summary:fields:OnAbyssCursedDelegate -->

> **Summary.** Callback invoked when abyss cursed delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayerVoidDelegate OnAbyssCursedDelegate;
```

Connected types: [FMIAPlayerVoidDelegate](MIAPlayerVoidDelegateDelegate.md).

### OnStaminaPenaltyBeginDelegate


<!-- auto-summary:fields:OnStaminaPenaltyBeginDelegate -->

> **Summary.** Callback invoked when stamina penalty begin delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayerVoidDelegate OnStaminaPenaltyBeginDelegate;
```

Connected types: [FMIAPlayerVoidDelegate](MIAPlayerVoidDelegateDelegate.md).

### OnStaminaPenaltyEndDelegate


<!-- auto-summary:fields:OnStaminaPenaltyEndDelegate -->

> **Summary.** Callback invoked when stamina penalty end delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayerVoidDelegate OnStaminaPenaltyEndDelegate;
```

Connected types: [FMIAPlayerVoidDelegate](MIAPlayerVoidDelegateDelegate.md).

### OnApplyLoadData


<!-- auto-summary:fields:OnApplyLoadData -->

> **Summary.** Callback invoked when apply load data occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayerVoidDelegate OnApplyLoadData;
```

Connected types: [FMIAPlayerVoidDelegate](MIAPlayerVoidDelegateDelegate.md).

### OnWeaponBrokenDelegate


<!-- auto-summary:fields:OnWeaponBrokenDelegate -->

> **Summary.** Callback invoked when weapon broken delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayerVoidDelegate OnWeaponBrokenDelegate;
```

Connected types: [FMIAPlayerVoidDelegate](MIAPlayerVoidDelegateDelegate.md).

### OnSkillStateChangedDelegate


<!-- auto-summary:fields:OnSkillStateChangedDelegate -->

> **Summary.** Callback invoked when skill state changed delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayerSkillStateChangedDelegate OnSkillStateChangedDelegate;
```

Connected types: [FMIAPlayerSkillStateChangedDelegate](MIAPlayerSkillStateChangedDelegateDelegate.md).

### OnClosedDebugMenuDelegate


<!-- auto-summary:fields:OnClosedDebugMenuDelegate -->

> **Summary.** Callback invoked when closed debug menu delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayerVoidDelegate OnClosedDebugMenuDelegate;
```

Connected types: [FMIAPlayerVoidDelegate](MIAPlayerVoidDelegateDelegate.md).

### OnCompletedGeneratePartsMeshDelegate


<!-- auto-summary:fields:OnCompletedGeneratePartsMeshDelegate -->

> **Summary.** Callback invoked when completed generate parts mesh delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayerVoidDelegate OnCompletedGeneratePartsMeshDelegate;
```

Connected types: [FMIAPlayerVoidDelegate](MIAPlayerVoidDelegateDelegate.md).

### StatusManager


<!-- auto-summary:fields:StatusManager -->

> **Summary.** Reference to the status manager object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIACharacterStatus* StatusManager;
```

Connected types: [UMIACharacterStatus](MIACharacterStatus.md).

### GenericPartsMeshSourceDataSet


<!-- auto-summary:fields:GenericPartsMeshSourceDataSet -->

> **Summary.** Reference to the generic parts mesh source data set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPartsMeshSourceDataSet* GenericPartsMeshSourceDataSet;
```

Connected types: [UMIAPartsMeshSourceDataSet](MIAPartsMeshSourceDataSet.md).

### NamedPartsMeshSourceDataSet


<!-- auto-summary:fields:NamedPartsMeshSourceDataSet -->

> **Summary.** Reference to the named parts mesh source data set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPartsMeshSourceDataSet* NamedPartsMeshSourceDataSet;
```

Connected types: [UMIAPartsMeshSourceDataSet](MIAPartsMeshSourceDataSet.md).

### RangedWeaponAbilityInfoSet


<!-- auto-summary:fields:RangedWeaponAbilityInfoSet -->

> **Summary.** Reference to the ranged weapon ability information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPlayerRangedWeaponAbilityInfoSet* RangedWeaponAbilityInfoSet;
```

Connected types: [UMIAPlayerRangedWeaponAbilityInfoSet](MIAPlayerRangedWeaponAbilityInfoSet.md).

### StaminaParamSet


<!-- auto-summary:fields:StaminaParamSet -->

> **Summary.** Reference to the stamina param set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPlayerStaminaParamSet* StaminaParamSet;
```

Connected types: [UMIAPlayerStaminaParamSet](MIAPlayerStaminaParamSet.md).

### CurrentL2R3AbilitiesTag


<!-- auto-summary:fields:CurrentL2R3AbilitiesTag -->

> **Summary.** Gameplay tag for current l2 r3 abilities tag.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayTag CurrentL2R3AbilitiesTag;
```

### LaunchParam


<!-- auto-summary:fields:LaunchParam -->

> **Summary.** Stored launch param value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIALaunchParam LaunchParam;
```

Connected types: [FMIALaunchParam](MIALaunchParam.md).

### GenericPurposLocation


<!-- auto-summary:fields:GenericPurposLocation -->

> **Summary.** Spatial value for generic purpos location.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector GenericPurposLocation;
```

### GenericPurposRotation


<!-- auto-summary:fields:GenericPurposRotation -->

> **Summary.** Spatial value for generic purpos rotation.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator GenericPurposRotation;
```

### GenericPurposVector


<!-- auto-summary:fields:GenericPurposVector -->

> **Summary.** Vector value for generic purpos vector.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector GenericPurposVector;
```

### GenericPurposIntegers


<!-- auto-summary:fields:GenericPurposIntegers -->

> **Summary.** Collection of generic purpos integers values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<int32> GenericPurposIntegers;
```

### RopeActorClass


<!-- auto-summary:fields:RopeActorClass -->

> **Summary.** Stored rope actor class value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<AActor> RopeActorClass;
```

### RopeSwingHelper


<!-- auto-summary:fields:RopeSwingHelper -->

> **Summary.** Reference to the rope swing helper object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIARopeSwingHelper* RopeSwingHelper;
```

Connected types: [AMIARopeSwingHelper](MIARopeSwingHelper.md).

### BattleCutInCameraParamSet


<!-- auto-summary:fields:BattleCutInCameraParamSet -->

> **Summary.** Reference to the battle cut in camera param set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIABattleCutInCameraParamSet* BattleCutInCameraParamSet;
```

Connected types: [UMIABattleCutInCameraParamSet](MIABattleCutInCameraParamSet.md).

### BoringTimerRateMin


<!-- auto-summary:fields:BoringTimerRateMin -->

> **Summary.** Numeric value for boring timer rate min.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float BoringTimerRateMin;
```

### BoringTimerRateMax


<!-- auto-summary:fields:BoringTimerRateMax -->

> **Summary.** Numeric value for boring timer rate max.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float BoringTimerRateMax;
```

### ButtonPressTwiceInterval


<!-- auto-summary:fields:ButtonPressTwiceInterval -->

> **Summary.** Numeric value for button press twice interval.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ButtonPressTwiceInterval;
```

### ButtonLongPressTime


<!-- auto-summary:fields:ButtonLongPressTime -->

> **Summary.** Timing value for button long press time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ButtonLongPressTime;
```

### CameraXAxisSensitivityScaleMin


<!-- auto-summary:fields:CameraXAxisSensitivityScaleMin -->

> **Summary.** Numeric value for camera x axis sensitivity scale min.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CameraXAxisSensitivityScaleMin;
```

### CameraXAxisSensitivityScaleMax


<!-- auto-summary:fields:CameraXAxisSensitivityScaleMax -->

> **Summary.** Numeric value for camera x axis sensitivity scale max.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CameraXAxisSensitivityScaleMax;
```

### CameraYAxisSensitivityScaleMin


<!-- auto-summary:fields:CameraYAxisSensitivityScaleMin -->

> **Summary.** Numeric value for camera y axis sensitivity scale min.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CameraYAxisSensitivityScaleMin;
```

### CameraYAxisSensitivityScaleMax


<!-- auto-summary:fields:CameraYAxisSensitivityScaleMax -->

> **Summary.** Numeric value for camera y axis sensitivity scale max.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CameraYAxisSensitivityScaleMax;
```

### MouseSensitivityScaleMin


<!-- auto-summary:fields:MouseSensitivityScaleMin -->

> **Summary.** Numeric value for mouse sensitivity scale min.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MouseSensitivityScaleMin;
```

### MouseSensitivityScaleMax


<!-- auto-summary:fields:MouseSensitivityScaleMax -->

> **Summary.** Numeric value for mouse sensitivity scale max.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MouseSensitivityScaleMax;
```

### BackpackItemId


<!-- auto-summary:fields:BackpackItemId -->

> **Summary.** Identifier for backpack item.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 BackpackItemId;
```

### SpawnType


<!-- auto-summary:fields:SpawnType -->

> **Summary.** Category or mode used for spawn type.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMIAPlayerSpawnType SpawnType;
```

Connected types: [EMIAPlayerSpawnType](EMIAPlayerSpawnType.md).

### CannotAddItemReason


<!-- auto-summary:fields:CannotAddItemReason -->

> **Summary.** Numeric value for cannot add item reason.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 CannotAddItemReason;
```

### bMontageCancelByJump


<!-- auto-summary:fields:bMontageCancelByJump -->

> **Summary.** Boolean flag for montage cancel by jump.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bMontageCancelByJump;
```

### bMontageCancelByAttack


<!-- auto-summary:fields:bMontageCancelByAttack -->

> **Summary.** Boolean flag for montage cancel by attack.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bMontageCancelByAttack;
```

### bMontageCancelByLever


<!-- auto-summary:fields:bMontageCancelByLever -->

> **Summary.** Boolean flag for montage cancel by lever.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bMontageCancelByLever;
```

### bMontageCancelByCombo


<!-- auto-summary:fields:bMontageCancelByCombo -->

> **Summary.** Boolean flag for montage cancel by combo.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bMontageCancelByCombo;
```

### MontageCancelBlendOutTime


<!-- auto-summary:fields:MontageCancelBlendOutTime -->

> **Summary.** Timing value for montage cancel blend out time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MontageCancelBlendOutTime;
```

### LastStandingLocation


<!-- auto-summary:fields:LastStandingLocation -->

> **Summary.** Spatial value for last standing location.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector LastStandingLocation;
```

### IsOffLedge


<!-- auto-summary:fields:IsOffLedge -->

> **Summary.** Boolean value for is off ledge.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool IsOffLedge;
```

### EquipHoldingItemGAClass


<!-- auto-summary:fields:EquipHoldingItemGAClass -->

> **Summary.** Stored equip holding item ga class value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> EquipHoldingItemGAClass;
```

### FishingGAClass


<!-- auto-summary:fields:FishingGAClass -->

> **Summary.** Stored fishing ga class value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> FishingGAClass;
```

### EvadeGAClass


<!-- auto-summary:fields:EvadeGAClass -->

> **Summary.** Stored evade ga class value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> EvadeGAClass;
```

### JumpLoopGAClass


<!-- auto-summary:fields:JumpLoopGAClass -->

> **Summary.** Stored jump loop ga class value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> JumpLoopGAClass;
```

### ClimbWallGAClass


<!-- auto-summary:fields:ClimbWallGAClass -->

> **Summary.** Stored climb wall ga class value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> ClimbWallGAClass;
```

### ClimbWallMantleDownGAClass


<!-- auto-summary:fields:ClimbWallMantleDownGAClass -->

> **Summary.** Stored climb wall mantle down ga class value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> ClimbWallMantleDownGAClass;
```

### ClimbWallAttackGAClass


<!-- auto-summary:fields:ClimbWallAttackGAClass -->

> **Summary.** Stored climb wall attack ga class value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> ClimbWallAttackGAClass;
```

### RopeAttackGAClass


<!-- auto-summary:fields:RopeAttackGAClass -->

> **Summary.** Stored rope attack ga class value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> RopeAttackGAClass;
```

### ComboAttackGAClass


<!-- auto-summary:fields:ComboAttackGAClass -->

> **Summary.** Stored combo attack ga class value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> ComboAttackGAClass;
```

### SlidingGAClass


<!-- auto-summary:fields:SlidingGAClass -->

> **Summary.** Stored sliding ga class value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> SlidingGAClass;
```

### LightGAClass


<!-- auto-summary:fields:LightGAClass -->

> **Summary.** Stored light ga class value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> LightGAClass;
```

### LockOnGAClass


<!-- auto-summary:fields:LockOnGAClass -->

> **Summary.** Stored lock on ga class value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> LockOnGAClass;
```

### BoringGAClass


<!-- auto-summary:fields:BoringGAClass -->

> **Summary.** Stored boring ga class value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> BoringGAClass;
```

### AbyssCurseGAClass


<!-- auto-summary:fields:AbyssCurseGAClass -->

> **Summary.** Stored abyss curse ga class value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> AbyssCurseGAClass;
```

### MontageCancelMontage


<!-- auto-summary:fields:MontageCancelMontage -->

> **Summary.** Reference to the montage cancel montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TWeakObjectPtr<UAnimMontage> MontageCancelMontage;
```

### RopeInteractingGimmick


<!-- auto-summary:fields:RopeInteractingGimmick -->

> **Summary.** Reference to the rope interacting gimmick object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TWeakObjectPtr<AMIAGimmickBase> RopeInteractingGimmick;
```

Connected types: [AMIAGimmickBase](MIAGimmickBase.md).

### RefFishingAreaActor


<!-- auto-summary:fields:RefFishingAreaActor -->

> **Summary.** Reference to the ref fishing area actor object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TWeakObjectPtr<AMIAFishingArea> RefFishingAreaActor;
```

Connected types: [AMIAFishingArea](MIAFishingArea.md).

### RefSupporterReg


<!-- auto-summary:fields:RefSupporterReg -->

> **Summary.** Reference to the ref supporter reg object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TWeakObjectPtr<AMIACharacterBase> RefSupporterReg;
```

Connected types: [AMIACharacterBase](MIACharacterBase.md).

### GimmickInteraction


<!-- auto-summary:fields:GimmickInteraction -->

> **Summary.** Reference to the gimmick interaction object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAGimmickInteractionComponent* GimmickInteraction;
```

Connected types: [UMIAGimmickInteractionComponent](MIAGimmickInteractionComponent.md).

### RopeActor


<!-- auto-summary:fields:RopeActor -->

> **Summary.** Reference to the rope actor object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIARopeBase* RopeActor;
```

Connected types: [AMIARopeBase](MIARopeBase.md).

### CurrentMontageCancel


<!-- auto-summary:fields:CurrentMontageCancel -->

> **Summary.** Reference to the current montage cancel object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TWeakObjectPtr<UMIAANS_MontageCancel> CurrentMontageCancel;
```

Connected types: [UMIAANS_MontageCancel](MIAANS_MontageCancel.md).

### ActiveCrawlAreas


<!-- auto-summary:fields:ActiveCrawlAreas -->

> **Summary.** Collection of active crawl areas values.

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
