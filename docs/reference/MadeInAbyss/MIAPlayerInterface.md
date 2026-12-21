# UMIAPlayerInterface

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Interface · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines player interface gameplay or editor data and behavior; extends interface.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAPlayerInterface">Open this type in the interactive class reference</a>

```cpp
class UMIAPlayerInterface : public UInterface
class IMIAPlayerInterface : public IInterface
```

## Inheritance and interfaces

- `UInterface` (engine/external)
- `IInterface` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [TakeBackpack](#fn-takebackpack) | overridable native event; callable |
| [StopForceFeedback](#fn-stopforcefeedback) | overridable native event; callable |
| [SetLastStandingLocation](#fn-setlaststandinglocation) | overridable native event; callable |
| [ResetLocationInfo](#fn-resetlocationinfo) | overridable native event; callable |
| [RemoveSkill](#fn-removeskill) | overridable native event; callable |
| [ReleaseSkill](#fn-releaseskill) | overridable native event; callable |
| [PutBackpack](#fn-putbackpack) | overridable native event; callable |
| [PlayVibration](#fn-playvibration) | overridable native event; callable |
| [PlayForceFeedback](#fn-playforcefeedback) | overridable native event; callable |
| [OnTakeBackpack](#fn-ontakebackpack) | overridable native event; callable |
| [OnSequenceStart](#fn-onsequencestart) | overridable native event; callable |
| [OnSequenceEnd](#fn-onsequenceend) | overridable native event; callable |
| [OnPutBackpack](#fn-onputbackpack) | overridable native event; callable |
| [OnOpenedSysMenu](#fn-onopenedsysmenu) | overridable native event; callable |
| [OnOpenedPauseMenu](#fn-onopenedpausemenu) | overridable native event; callable |
| [OnDrawnWater](#fn-ondrawnwater) | overridable native event; callable |
| [OnClosedSysMenu](#fn-onclosedsysmenu) | overridable native event; callable |
| [OnClosedPauseMenu](#fn-onclosedpausemenu) | overridable native event; callable |
| [OnClosedOptionMenu](#fn-onclosedoptionmenu) | overridable native event; callable |
| [OnClosedEquipMenu](#fn-onclosedequipmenu) | overridable native event; callable |
| [LightOn](#fn-lighton) | overridable native event; callable |
| [LightOff](#fn-lightoff) | overridable native event; callable |
| [ItemSwitchOn](#fn-itemswitchon) | overridable native event; callable |
| [ItemSwitchOff](#fn-itemswitchoff) | overridable native event; callable |
| [IsReleaseSkill](#fn-isreleaseskill) | overridable native event; pure (UE4 const/output rule) |
| [IsOverWeight](#fn-isoverweight) | overridable native event; pure (UE4 const/output rule) |
| [IsLightOn](#fn-islighton) | overridable native event; pure (UE4 const/output rule) |
| [IsItemSwitchOn](#fn-isitemswitchon) | overridable native event; pure (UE4 const/output rule) |
| [IsHoldingItem](#fn-isholdingitem) | overridable native event; pure (UE4 const/output rule) |
| [IsEquippingBackpack](#fn-isequippingbackpack) | overridable native event; pure (UE4 const/output rule) |
| [IsEnableNotifyStateTick](#fn-isenablenotifystatetick) | overridable native event; pure (UE4 const/output rule) |
| [IsEnableNotifyState](#fn-isenablenotifystate) | overridable native event; pure (UE4 const/output rule) |
| [GetSkillRank](#fn-getskillrank) | overridable native event; pure (UE4 const/output rule) |
| [GetSkillNewEffectValue](#fn-getskillneweffectvalue) | overridable native event; pure (UE4 const/output rule) |
| [GetSkillEffectValue](#fn-getskilleffectvalue) | overridable native event; pure (UE4 const/output rule) |
| [GetSetupTentStaticMesh](#fn-getsetuptentstaticmesh) | overridable native event; pure (UE4 const/output rule) |
| [GetSetupTentItemId](#fn-getsetuptentitemid) | overridable native event; pure (UE4 const/output rule) |
| [GetSelectOthers](#fn-getselectothers) | overridable native event; pure (UE4 const/output rule) |
| [GetSelectItemId](#fn-getselectitemid) | overridable native event; pure (UE4 const/output rule) |
| [GetSelectItem](#fn-getselectitem) | overridable native event; pure (UE4 const/output rule) |
| [GetItemIdByTag](#fn-getitemidbytag) | overridable native event; pure (UE4 const/output rule) |
| [GetGimmickInteractionComponent](#fn-getgimmickinteractioncomponent) | overridable native event; pure (UE4 const/output rule) |
| [GetCurrentInteractingGimmick](#fn-getcurrentinteractinggimmick) | overridable native event; pure (UE4 const/output rule) |
| [GetClimbWallComponent](#fn-getclimbwallcomponent) | overridable native event; pure (UE4 const/output rule) |
| [GetBackpackItemId](#fn-getbackpackitemid) | overridable native event; pure (UE4 const/output rule) |
| [ForceOverWeight](#fn-forceoverweight) | overridable native event; callable |
| [ConsumeCurrentItem](#fn-consumecurrentitem) | overridable native event; callable |
| [CanSelectStatusMenu](#fn-canselectstatusmenu) | overridable native event; pure (UE4 const/output rule) |
| [CalcFallDamage](#fn-calcfalldamage) | overridable native event; pure (UE4 const/output rule) |

<a id="fn-takebackpack"></a>
### TakeBackpack


<!-- auto-summary:methods:TakeBackpack -->

> **Summary.** Performs take backpack using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void TakeBackpack(int32 BackpackItemId);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `BackpackItemId` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-stopforcefeedback"></a>
### StopForceFeedback


<!-- auto-summary:methods:StopForceFeedback -->

> **Summary.** Stops force feedback playback or behavior.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void StopForceFeedback(UForceFeedbackEffect* FFBE, FName TagName);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `FFBE` | Input | `UForceFeedbackEffect*` | — |
| `TagName` | Input | `FName` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setlaststandinglocation"></a>
### SetLastStandingLocation


<!-- auto-summary:methods:SetLastStandingLocation -->

> **Summary.** Sets or updates last standing location.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void SetLastStandingLocation(FVector Location);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Location` | Input | `FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-resetlocationinfo"></a>
### ResetLocationInfo


<!-- auto-summary:methods:ResetLocationInfo -->

> **Summary.** Resets location information to its default state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void ResetLocationInfo(FVector Location);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Location` | Input | `FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-removeskill"></a>
### RemoveSkill


<!-- auto-summary:methods:RemoveSkill -->

> **Summary.** Removes skill from the relevant state or collection.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void RemoveSkill(int32 skillId);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `skillId` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-releaseskill"></a>
### ReleaseSkill


<!-- auto-summary:methods:ReleaseSkill -->

> **Summary.** Releases skill data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void ReleaseSkill(int32 skillId);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `skillId` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-putbackpack"></a>
### PutBackpack


<!-- auto-summary:methods:PutBackpack -->

> **Summary.** Performs put backpack using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void PutBackpack();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playvibration"></a>
### PlayVibration


<!-- auto-summary:methods:PlayVibration -->

> **Summary.** Starts vibration playback or behavior.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void PlayVibration(const FGameplayTag& Tag);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tag` | Input | `const FGameplayTag&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playforcefeedback"></a>
### PlayForceFeedback


<!-- auto-summary:methods:PlayForceFeedback -->

> **Summary.** Starts force feedback playback or behavior.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void PlayForceFeedback(UForceFeedbackEffect* FFBE, bool bLooping, FName TagName);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `FFBE` | Input | `UForceFeedbackEffect*` | — |
| `bLooping` | Input | `bool` | — |
| `TagName` | Input | `FName` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ontakebackpack"></a>
### OnTakeBackpack


<!-- auto-summary:methods:OnTakeBackpack -->

> **Summary.** Handles the take backpack event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnTakeBackpack(int32 BackpackItemId, bool initialVisibility);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `BackpackItemId` | Input | `int32` | — |
| `initialVisibility` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onsequencestart"></a>
### OnSequenceStart


<!-- auto-summary:methods:OnSequenceStart -->

> **Summary.** Handles the sequence start event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnSequenceStart();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onsequenceend"></a>
### OnSequenceEnd


<!-- auto-summary:methods:OnSequenceEnd -->

> **Summary.** Handles the sequence end event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnSequenceEnd();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onputbackpack"></a>
### OnPutBackpack


<!-- auto-summary:methods:OnPutBackpack -->

> **Summary.** Handles the put backpack event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnPutBackpack();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onopenedsysmenu"></a>
### OnOpenedSysMenu


<!-- auto-summary:methods:OnOpenedSysMenu -->

> **Summary.** Handles the opened sys menu event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnOpenedSysMenu();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onopenedpausemenu"></a>
### OnOpenedPauseMenu


<!-- auto-summary:methods:OnOpenedPauseMenu -->

> **Summary.** Handles the opened pause menu event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnOpenedPauseMenu();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ondrawnwater"></a>
### OnDrawnWater


<!-- auto-summary:methods:OnDrawnWater -->

> **Summary.** Handles the drawn water event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnDrawnWater();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onclosedsysmenu"></a>
### OnClosedSysMenu


<!-- auto-summary:methods:OnClosedSysMenu -->

> **Summary.** Handles the closed sys menu event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnClosedSysMenu();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onclosedpausemenu"></a>
### OnClosedPauseMenu


<!-- auto-summary:methods:OnClosedPauseMenu -->

> **Summary.** Handles the closed pause menu event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnClosedPauseMenu();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onclosedoptionmenu"></a>
### OnClosedOptionMenu


<!-- auto-summary:methods:OnClosedOptionMenu -->

> **Summary.** Handles the closed option menu event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnClosedOptionMenu();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onclosedequipmenu"></a>
### OnClosedEquipMenu


<!-- auto-summary:methods:OnClosedEquipMenu -->

> **Summary.** Handles the closed equip menu event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnClosedEquipMenu();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-lighton"></a>
### LightOn


<!-- auto-summary:methods:LightOn -->

> **Summary.** Performs light on using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void LightOn();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-lightoff"></a>
### LightOff


<!-- auto-summary:methods:LightOff -->

> **Summary.** Performs light off using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void LightOff();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-itemswitchon"></a>
### ItemSwitchOn


<!-- auto-summary:methods:ItemSwitchOn -->

> **Summary.** Performs item switch on using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void ItemSwitchOn();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-itemswitchoff"></a>
### ItemSwitchOff


<!-- auto-summary:methods:ItemSwitchOff -->

> **Summary.** Performs item switch off using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void ItemSwitchOff();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isreleaseskill"></a>
### IsReleaseSkill


<!-- auto-summary:methods:IsReleaseSkill -->

> **Summary.** Reports whether release skill is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool IsReleaseSkill(int32 skillId) const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `skillId` | Input | `int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isoverweight"></a>
### IsOverWeight


<!-- auto-summary:methods:IsOverWeight -->

> **Summary.** Reports whether over weight is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool IsOverWeight() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-islighton"></a>
### IsLightOn


<!-- auto-summary:methods:IsLightOn -->

> **Summary.** Reports whether light on is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool IsLightOn() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isitemswitchon"></a>
### IsItemSwitchOn


<!-- auto-summary:methods:IsItemSwitchOn -->

> **Summary.** Reports whether item switch on is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool IsItemSwitchOn() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isholdingitem"></a>
### IsHoldingItem


<!-- auto-summary:methods:IsHoldingItem -->

> **Summary.** Reports whether holding item is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool IsHoldingItem(FGameplayTag ItemTag) const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemTag` | Input | `FGameplayTag` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isequippingbackpack"></a>
### IsEquippingBackpack


<!-- auto-summary:methods:IsEquippingBackpack -->

> **Summary.** Reports whether equipping backpack is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool IsEquippingBackpack() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isenablenotifystatetick"></a>
### IsEnableNotifyStateTick


<!-- auto-summary:methods:IsEnableNotifyStateTick -->

> **Summary.** Reports whether enable notify state tick is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool IsEnableNotifyStateTick(UObject* ans, const FGameplayTag& Tag) const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ans` | Input | `UObject*` | — |
| `Tag` | Input | `const FGameplayTag&` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isenablenotifystate"></a>
### IsEnableNotifyState


<!-- auto-summary:methods:IsEnableNotifyState -->

> **Summary.** Reports whether enable notify state is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool IsEnableNotifyState(UObject* ans, const FGameplayTag& Tag) const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ans` | Input | `UObject*` | — |
| `Tag` | Input | `const FGameplayTag&` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getskillrank"></a>
### GetSkillRank


<!-- auto-summary:methods:GetSkillRank -->

> **Summary.** Returns skill rank data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
int32 GetSkillRank(const ESkillKind Kind) const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const ESkillKind` | [ESkillKind](ESkillKind.md) |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getskillneweffectvalue"></a>
### GetSkillNewEffectValue


<!-- auto-summary:methods:GetSkillNewEffectValue -->

> **Summary.** Returns skill new effect value data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
float GetSkillNewEffectValue(const ESkillEffectKind Effect, const ESkillSubCategory SubCate) const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Effect` | Input | `const ESkillEffectKind` | [ESkillEffectKind](ESkillEffectKind.md) |
| `SubCate` | Input | `const ESkillSubCategory` | [ESkillSubCategory](ESkillSubCategory.md) |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getskilleffectvalue"></a>
### GetSkillEffectValue


<!-- auto-summary:methods:GetSkillEffectValue -->

> **Summary.** Returns skill effect value data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
float GetSkillEffectValue(const ESkillKind Kind, const ESkillEffectKind Effect) const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const ESkillKind` | [ESkillKind](ESkillKind.md) |
| `Effect` | Input | `const ESkillEffectKind` | [ESkillEffectKind](ESkillEffectKind.md) |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsetuptentstaticmesh"></a>
### GetSetupTentStaticMesh


<!-- auto-summary:methods:GetSetupTentStaticMesh -->

> **Summary.** Returns setup tent static mesh data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
UStaticMesh* GetSetupTentStaticMesh() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `UStaticMesh*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsetuptentitemid"></a>
### GetSetupTentItemId


<!-- auto-summary:methods:GetSetupTentItemId -->

> **Summary.** Returns setup tent item identifier data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
int32 GetSetupTentItemId() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getselectothers"></a>
### GetSelectOthers


<!-- auto-summary:methods:GetSelectOthers -->

> **Summary.** Returns select others data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
FMIAItem GetSelectOthers() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FMIAItem` | [FMIAItem](MIAItem.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getselectitemid"></a>
### GetSelectItemId


<!-- auto-summary:methods:GetSelectItemId -->

> **Summary.** Returns select item identifier data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
int32 GetSelectItemId() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getselectitem"></a>
### GetSelectItem


<!-- auto-summary:methods:GetSelectItem -->

> **Summary.** Writes out item, out setting output values.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void GetSelectItem(FMIAItem& outItem, FMIAItem& outSetting) const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `outItem` | Output reference | `FMIAItem&` | [FMIAItem](MIAItem.md) |
| `outSetting` | Output reference | `FMIAItem&` | [FMIAItem](MIAItem.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getitemidbytag"></a>
### GetItemIdByTag


<!-- auto-summary:methods:GetItemIdByTag -->

> **Summary.** Returns item identifier by tag data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
int32 GetItemIdByTag(const FGameplayTag& Tag) const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tag` | Input | `const FGameplayTag&` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getgimmickinteractioncomponent"></a>
### GetGimmickInteractionComponent


<!-- auto-summary:methods:GetGimmickInteractionComponent -->

> **Summary.** Returns gimmick interaction component data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
UMIAGimmickInteractionComponent* GetGimmickInteractionComponent() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `UMIAGimmickInteractionComponent*` | [UMIAGimmickInteractionComponent](MIAGimmickInteractionComponent.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrentinteractinggimmick"></a>
### GetCurrentInteractingGimmick


<!-- auto-summary:methods:GetCurrentInteractingGimmick -->

> **Summary.** Returns current interacting gimmick data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
AMIAGimmickBase* GetCurrentInteractingGimmick() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `AMIAGimmickBase*` | [AMIAGimmickBase](MIAGimmickBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getclimbwallcomponent"></a>
### GetClimbWallComponent


<!-- auto-summary:methods:GetClimbWallComponent -->

> **Summary.** Returns climb wall component data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
UMIAClimbWallComponent* GetClimbWallComponent() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `UMIAClimbWallComponent*` | [UMIAClimbWallComponent](MIAClimbWallComponent.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getbackpackitemid"></a>
### GetBackpackItemId


<!-- auto-summary:methods:GetBackpackItemId -->

> **Summary.** Returns backpack item identifier data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
int32 GetBackpackItemId() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-forceoverweight"></a>
### ForceOverWeight


<!-- auto-summary:methods:ForceOverWeight -->

> **Summary.** Performs force over weight using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void ForceOverWeight(bool bEnable);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bEnable` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-consumecurrentitem"></a>
### ConsumeCurrentItem


<!-- auto-summary:methods:ConsumeCurrentItem -->

> **Summary.** Performs consume current item using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool ConsumeCurrentItem(bool bConsumeOnly);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bConsumeOnly` | Input | `bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canselectstatusmenu"></a>
### CanSelectStatusMenu


<!-- auto-summary:methods:CanSelectStatusMenu -->

> **Summary.** Checks whether select status menu is allowed.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
int32 CanSelectStatusMenu(const EStatusActionItem Item) const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Item` | Input | `const EStatusActionItem` | [EStatusActionItem](EStatusActionItem.md) |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-calcfalldamage"></a>
### CalcFallDamage


<!-- auto-summary:methods:CalcFallDamage -->

> **Summary.** Calculates fall damage from supplied values.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
float CalcFallDamage(FVector Location) const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Location` | Input | `FVector` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerBase](MIAPlayerBase.md) | inherits | parent / interface |
| [UMIAGA_PlayerBase](MIAGA_PlayerBase.md) | inherits | parent / interface |
