# AMIAEnemyBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Common enemy actor behavior for health, attacks, damage, targeting, and spawner lifecycle.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAEnemyBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAEnemyBase : public AMIAAICharacterBase
```

## Inheritance and interfaces

- [AMIAAICharacterBase](MIAAICharacterBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SuccessQTE](#fn-successqte) | callable |
| [SubclassToEnemyID](#fn-subclasstoenemyid) | callable; static |
| [SetSneakingMarkUpdate](#fn-setsneakingmarkupdate) | callable |
| [SetPenddingKill](#fn-setpenddingkill) | callable |
| [PlayEnemySe](#fn-playenemyse) | callable |
| [OnUpdateGauge](#fn-onupdategauge) | Blueprint implementation event; callable |
| [OnSpawned](#fn-onspawned) | Blueprint implementation event; callable |
| [OnShowTargeting](#fn-onshowtargeting) | Blueprint implementation event; callable |
| [OnShowLost](#fn-onshowlost) | Blueprint implementation event; callable |
| [OnShowGauge](#fn-onshowgauge) | Blueprint implementation event; callable |
| [OnPreDisappear](#fn-onpredisappear) | callable |
| [OnNotifyItemOn](#fn-onnotifyitemon) | Blueprint implementation event; callable |
| [OnNotifyItemOff](#fn-onnotifyitemoff) | Blueprint implementation event; callable |
| [OnNotifyHitColsOn](#fn-onnotifyhitcolson) | Blueprint implementation event; callable |
| [OnNotifyHitColsOff](#fn-onnotifyhitcolsoff) | Blueprint implementation event; callable |
| [OnHitCollisionOverlap](#fn-onhitcollisionoverlap) | callable |
| [OnHideSneakingMark](#fn-onhidesneakingmark) | Blueprint implementation event; callable |
| [OnActivityEnd](#fn-onactivityend) | Blueprint implementation event; callable |
| [LotteryMaterials](#fn-lotterymaterials) | callable |
| [KillEnemy](#fn-killenemy) | overridable native event; callable |
| [IsTerritoryInside](#fn-isterritoryinside) | pure |
| [IsTaking](#fn-istaking) | pure |
| [IsSneaking](#fn-issneaking) | pure |
| [IsSignOfPlayer](#fn-issignofplayer) | pure |
| [IsPlayQTE](#fn-isplayqte) | callable |
| [GetTakingWait](#fn-gettakingwait) | pure |
| [GetDeadMontage](#fn-getdeadmontage) | callable |
| [GetDamageType](#fn-getdamagetype) | callable |
| [GetCalcedAttackValue](#fn-getcalcedattackvalue) | pure |
| [GetAttackValue](#fn-getattackvalue) | pure |
| [GetAttackInfo](#fn-getattackinfo) | pure |
| [FailedQTE](#fn-failedqte) | callable |
| [EventSendDamage](#fn-eventsenddamage) | Blueprint implementation event; callable |
| [CheckSneaking](#fn-checksneaking) | pure |
| [CalcDamage](#fn-calcdamage) | callable |

<a id="fn-successqte"></a>
### SuccessQTE


<!-- auto-summary:methods:SuccessQTE -->

> **Summary.** Handles success quick-time event.

```cpp
UFUNCTION(BlueprintCallable)
void SuccessQTE();
```

**Target:** a live `AMIAEnemyBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-subclasstoenemyid"></a>
### SubclassToEnemyID


<!-- auto-summary:methods:SubclassToEnemyID -->

> **Summary.** Performs the subclass to enemy id operation.

```cpp
UFUNCTION(BlueprintCallable)
static int32 SubclassToEnemyID(const TSubclassOf<AMIAEnemyBase> SubClass);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `SubClass` | Input | `const TSubclassOf<AMIAEnemyBase>` | [AMIAEnemyBase](MIAEnemyBase.md) |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setsneakingmarkupdate"></a>
### SetSneakingMarkUpdate


<!-- auto-summary:methods:SetSneakingMarkUpdate -->

> **Summary.** Sets sneaking mark update.

```cpp
UFUNCTION(BlueprintCallable)
void SetSneakingMarkUpdate(bool bIsUpdate);
```

**Target:** a live `AMIAEnemyBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bIsUpdate` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setpenddingkill"></a>
### SetPenddingKill


<!-- auto-summary:methods:SetPenddingKill -->

> **Summary.** Sets pendding kill.

```cpp
UFUNCTION(BlueprintCallable)
void SetPenddingKill(bool flag);
```

**Target:** a live `AMIAEnemyBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `flag` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playenemyse"></a>
### PlayEnemySe


<!-- auto-summary:methods:PlayEnemySe -->

> **Summary.** Plays enemy se.

```cpp
UFUNCTION(BlueprintCallable)
UAudioComponent* PlayEnemySe(EEnemySeKind Kind, int32 ID);
```

**Target:** a live `AMIAEnemyBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `EEnemySeKind` | [EEnemySeKind](EEnemySeKind.md) |
| `ID` | Input | `int32` | — |
| Return value | Output | `UAudioComponent*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onupdategauge"></a>
### OnUpdateGauge


<!-- auto-summary:methods:OnUpdateGauge -->

> **Summary.** Handles the update gauge event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnUpdateGauge(bool bIsAnimation);
```

**Target:** a live `AMIAEnemyBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bIsAnimation` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onspawned"></a>
### OnSpawned


<!-- auto-summary:methods:OnSpawned -->

> **Summary.** Handles the spawned event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnSpawned(const bool bIsBeginPlay);
```

**Target:** a live `AMIAEnemyBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bIsBeginPlay` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onshowtargeting"></a>
### OnShowTargeting


<!-- auto-summary:methods:OnShowTargeting -->

> **Summary.** Handles the show targeting event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnShowTargeting();
```

**Target:** a live `AMIAEnemyBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onshowlost"></a>
### OnShowLost


<!-- auto-summary:methods:OnShowLost -->

> **Summary.** Handles the show lost event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnShowLost();
```

**Target:** a live `AMIAEnemyBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onshowgauge"></a>
### OnShowGauge


<!-- auto-summary:methods:OnShowGauge -->

> **Summary.** Handles the show gauge event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnShowGauge(bool bShow);
```

**Target:** a live `AMIAEnemyBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bShow` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onpredisappear"></a>
### OnPreDisappear


<!-- auto-summary:methods:OnPreDisappear -->

> **Summary.** Handles the pre disappear event.

```cpp
UFUNCTION(BlueprintCallable)
void OnPreDisappear();
```

**Target:** a live `AMIAEnemyBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onnotifyitemon"></a>
### OnNotifyItemOn


<!-- auto-summary:methods:OnNotifyItemOn -->

> **Summary.** Handles the notify item on event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnNotifyItemOn(float TotalDuration);
```

**Target:** a live `AMIAEnemyBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TotalDuration` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onnotifyitemoff"></a>
### OnNotifyItemOff


<!-- auto-summary:methods:OnNotifyItemOff -->

> **Summary.** Handles the notify item off event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnNotifyItemOff();
```

**Target:** a live `AMIAEnemyBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onnotifyhitcolson"></a>
### OnNotifyHitColsOn


<!-- auto-summary:methods:OnNotifyHitColsOn -->

> **Summary.** Handles the notify hit cols on event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnNotifyHitColsOn(float TotalDuration);
```

**Target:** a live `AMIAEnemyBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TotalDuration` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onnotifyhitcolsoff"></a>
### OnNotifyHitColsOff


<!-- auto-summary:methods:OnNotifyHitColsOff -->

> **Summary.** Handles the notify hit cols off event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnNotifyHitColsOff();
```

**Target:** a live `AMIAEnemyBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onhitcollisionoverlap"></a>
### OnHitCollisionOverlap


<!-- auto-summary:methods:OnHitCollisionOverlap -->

> **Summary.** Handles the hit collision overlap event.

```cpp
UFUNCTION(BlueprintCallable)
void OnHitCollisionOverlap(UPrimitiveComponent* OverlappedComp, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex, bool bFromSweep, const FHitResult& SweepResult);
```

**Target:** a live `AMIAEnemyBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OverlappedComp` | Input | `UPrimitiveComponent*` | — |
| `OtherActor` | Input | `AActor*` | — |
| `OtherComp` | Input | `UPrimitiveComponent*` | — |
| `OtherBodyIndex` | Input | `int32` | — |
| `bFromSweep` | Input | `bool` | — |
| `SweepResult` | Input | `const FHitResult&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onhidesneakingmark"></a>
### OnHideSneakingMark


<!-- auto-summary:methods:OnHideSneakingMark -->

> **Summary.** Handles the hide sneaking mark event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnHideSneakingMark();
```

**Target:** a live `AMIAEnemyBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onactivityend"></a>
### OnActivityEnd


<!-- auto-summary:methods:OnActivityEnd -->

> **Summary.** Handles the activity end event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnActivityEnd();
```

**Target:** a live `AMIAEnemyBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-lotterymaterials"></a>
### LotteryMaterials


<!-- auto-summary:methods:LotteryMaterials -->

> **Summary.** Handles lottery materials.

```cpp
UFUNCTION(BlueprintCallable)
void LotteryMaterials(TArray<int32>& Materials);
```

**Target:** a live `AMIAEnemyBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Materials` | Output reference | `TArray<int32>&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-killenemy"></a>
### KillEnemy


<!-- auto-summary:methods:KillEnemy -->

> **Summary.** Notifies the owner spawner that this enemy was killed and marks its death complete.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void KillEnemy();
```

**Target:** a live `AMIAEnemyBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isterritoryinside"></a>
### IsTerritoryInside


<!-- auto-summary:methods:IsTerritoryInside -->

> **Summary.** Checks whether a location is within the enemy’s spawner territory.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsTerritoryInside(float Offset) const;
```

**Target:** a live `AMIAEnemyBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Offset` | Input | `float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-istaking"></a>
### IsTaking


<!-- auto-summary:methods:IsTaking -->

> **Summary.** Checks whether the enemy is currently being grabbed or carried.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsTaking();
```

**Target:** a live `AMIAEnemyBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-issneaking"></a>
### IsSneaking


<!-- auto-summary:methods:IsSneaking -->

> **Summary.** Checks whether it is sneaking.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsSneaking(const AMIACharacterBase* TargetActor) const;
```

**Target:** a live `AMIAEnemyBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TargetActor` | Input | `const AMIACharacterBase*` | [AMIACharacterBase](MIACharacterBase.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-issignofplayer"></a>
### IsSignOfPlayer


<!-- auto-summary:methods:IsSignOfPlayer -->

> **Summary.** Reports whether the owning spawner’s current player-sign flag is set.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsSignOfPlayer() const;
```

**Target:** a live `AMIAEnemyBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isplayqte"></a>
### IsPlayQTE


<!-- auto-summary:methods:IsPlayQTE -->

> **Summary.** Checks whether the enemy is in a Quick Time Event.

```cpp
UFUNCTION(BlueprintCallable)
bool IsPlayQTE(AMIASpawnSimple*& Spawner, AActor*& CameraActor);
```

**Target:** a live `AMIAEnemyBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Spawner` | Output reference | `AMIASpawnSimple*&` | [AMIASpawnSimple](MIASpawnSimple.md) |
| `CameraActor` | Output reference | `AActor*&` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-gettakingwait"></a>
### GetTakingWait


<!-- auto-summary:methods:GetTakingWait -->

> **Summary.** Returns taking wait.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetTakingWait();
```

**Target:** a live `AMIAEnemyBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getdeadmontage"></a>
### GetDeadMontage


<!-- auto-summary:methods:GetDeadMontage -->

> **Summary.** Returns dead montage.

```cpp
UFUNCTION(BlueprintCallable)
UAnimMontage* GetDeadMontage();
```

**Target:** a live `AMIAEnemyBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `UAnimMontage*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getdamagetype"></a>
### GetDamageType


<!-- auto-summary:methods:GetDamageType -->

> **Summary.** Returns damage type.

```cpp
UFUNCTION(BlueprintCallable)
TSubclassOf<UMIADamageTypeBase> GetDamageType(int32 InAttackID, const AActor* Target);
```

**Target:** a live `AMIAEnemyBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InAttackID` | Input | `int32` | — |
| `Target` | Input | `const AActor*` | — |
| Return value | Output | `TSubclassOf<UMIADamageTypeBase>` | [UMIADamageTypeBase](MIADamageTypeBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcalcedattackvalue"></a>
### GetCalcedAttackValue


<!-- auto-summary:methods:GetCalcedAttackValue -->

> **Summary.** Returns calced attack value.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
void GetCalcedAttackValue(const AActor* Target, float& DamageValue, TSubclassOf<UMIADamageTypeBase>& DamageType);
```

**Target:** a live `AMIAEnemyBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Target` | Input | `const AActor*` | — |
| `DamageValue` | Output reference | `float&` | — |
| `DamageType` | Output reference | `TSubclassOf<UMIADamageTypeBase>&` | [UMIADamageTypeBase](MIADamageTypeBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getattackvalue"></a>
### GetAttackValue


<!-- auto-summary:methods:GetAttackValue -->

> **Summary.** Returns attack value.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetAttackValue(int32 InAttackID) const;
```

**Target:** a live `AMIAEnemyBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InAttackID` | Input | `int32` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getattackinfo"></a>
### GetAttackInfo


<!-- auto-summary:methods:GetAttackInfo -->

> **Summary.** Returns attack information data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool GetAttackInfo(int32 InAttackID, FMIAMonsterAttackInfomation& OutAttackInfo) const;
```

**Target:** a live `AMIAEnemyBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InAttackID` | Input | `int32` | — |
| `OutAttackInfo` | Output reference | `FMIAMonsterAttackInfomation&` | [FMIAMonsterAttackInfomation](MIAMonsterAttackInfomation.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-failedqte"></a>
### FailedQTE


<!-- auto-summary:methods:FailedQTE -->

> **Summary.** Handles failed quick-time event.

```cpp
UFUNCTION(BlueprintCallable)
void FailedQTE(const float RecoveryAmount);
```

**Target:** a live `AMIAEnemyBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `RecoveryAmount` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-eventsenddamage"></a>
### EventSendDamage


<!-- auto-summary:methods:EventSendDamage -->

> **Summary.** Handles the send damage event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void EventSendDamage(AActor* DamagedActor, float BaseDamage, FVector HitFromDirection, FHitResult HitInfo, TSubclassOf<UMIADamageTypeBase> DamageTypeClass);
```

**Target:** a live `AMIAEnemyBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `DamagedActor` | Input | `AActor*` | — |
| `BaseDamage` | Input | `float` | — |
| `HitFromDirection` | Input | `FVector` | — |
| `HitInfo` | Input | `FHitResult` | — |
| `DamageTypeClass` | Input | `TSubclassOf<UMIADamageTypeBase>` | [UMIADamageTypeBase](MIADamageTypeBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-checksneaking"></a>
### CheckSneaking


<!-- auto-summary:methods:CheckSneaking -->

> **Summary.** Checks sneaking.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool CheckSneaking(const AMIACharacterBase* TargetActor) const;
```

**Target:** a live `AMIAEnemyBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TargetActor` | Input | `const AMIACharacterBase*` | [AMIACharacterBase](MIACharacterBase.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-calcdamage"></a>
### CalcDamage


<!-- auto-summary:methods:CalcDamage -->

> **Summary.** Calculates damage from supplied values.

```cpp
UFUNCTION(BlueprintCallable)
void CalcDamage(EMIADamageResultEnum& OutPin, float damageAmount, TSubclassOf<UDamageType> DamageTypeClass, const AActor* DamageCauser);
```

**Target:** a live `AMIAEnemyBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OutPin` | Output reference | `EMIADamageResultEnum&` | [EMIADamageResultEnum](EMIADamageResultEnum.md) |
| `damageAmount` | Input | `float` | — |
| `DamageTypeClass` | Input | `TSubclassOf<UDamageType>` | — |
| `DamageCauser` | Input | `const AActor*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### OnPreDisappearDelegate


<!-- auto-summary:fields:OnPreDisappearDelegate -->

> **Summary.** Callback invoked when pre disappear delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterVoidDelegate OnPreDisappearDelegate;
```

Connected types: [FMIACharacterVoidDelegate](MIACharacterVoidDelegateDelegate.md).

### DeadAsset


<!-- auto-summary:fields:DeadAsset -->

> **Summary.** Reference to the dead asset object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* DeadAsset;
```

### NumbnessDeadAsset


<!-- auto-summary:fields:NumbnessDeadAsset -->

> **Summary.** Reference to the numbness dead asset object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* NumbnessDeadAsset;
```

### DeadAssetQTE


<!-- auto-summary:fields:DeadAssetQTE -->

> **Summary.** Reference to the dead asset Quick Time Event object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* DeadAssetQTE;
```

### EnemySoundAsset


<!-- auto-summary:fields:EnemySoundAsset -->

> **Summary.** Reference to the enemy sound asset object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
USoundCue* EnemySoundAsset;
```

### DamageFromPickel


<!-- auto-summary:fields:DamageFromPickel -->

> **Summary.** Reference to the damage from pickel object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
USoundCue* DamageFromPickel;
```

### DamageFromMachete


<!-- auto-summary:fields:DamageFromMachete -->

> **Summary.** Reference to the damage from machete object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
USoundCue* DamageFromMachete;
```

### DamageFromGun


<!-- auto-summary:fields:DamageFromGun -->

> **Summary.** Reference to the damage from gun object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
USoundCue* DamageFromGun;
```

### DamageFromBow


<!-- auto-summary:fields:DamageFromBow -->

> **Summary.** Reference to the damage from bow object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
USoundCue* DamageFromBow;
```

### DamageFromReg


<!-- auto-summary:fields:DamageFromReg -->

> **Summary.** Reference to the damage from reg object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
USoundCue* DamageFromReg;
```

### BloodyEffectParticle


<!-- auto-summary:fields:BloodyEffectParticle -->

> **Summary.** Reference to the bloody effect particle object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UParticleSystem* BloodyEffectParticle;
```

### EnemyId


<!-- auto-summary:fields:EnemyId -->

> **Summary.** Identifier for enemy.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 EnemyId;
```

### PlateOffsetZ


<!-- auto-summary:fields:PlateOffsetZ -->

> **Summary.** Numeric value for plate offset z.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float PlateOffsetZ;
```

### SpawnCheckRadius


<!-- auto-summary:fields:SpawnCheckRadius -->

> **Summary.** Spatial limit or size for spawn check radius.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SpawnCheckRadius;
```

### Rank


<!-- auto-summary:fields:Rank -->

> **Summary.** Category or mode used for rank.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMonsterRank Rank;
```

Connected types: [EMonsterRank](EMonsterRank.md).

### bEnableGauge


<!-- auto-summary:fields:bEnableGauge -->

> **Summary.** Controls whether gauge is enabled.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bEnableGauge;
```

### bInitializedHPGauge


<!-- auto-summary:fields:bInitializedHPGauge -->

> **Summary.** Records whether the enemy health gauge was initialized.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bInitializedHPGauge;
```

### bEndOfDeath


<!-- auto-summary:fields:bEndOfDeath -->

> **Summary.** Indicates the enemy death sequence has completed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bEndOfDeath;
```

### bKilledByPlayer


<!-- auto-summary:fields:bKilledByPlayer -->

> **Summary.** Records whether a player caused the enemy death.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bKilledByPlayer;
```

### KilledWeapon


<!-- auto-summary:fields:KilledWeapon -->

> **Summary.** Category or mode used for killed weapon.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EWeaponKind KilledWeapon;
```

Connected types: [EWeaponKind](EWeaponKind.md).

### KillZ


<!-- auto-summary:fields:KillZ -->

> **Summary.** Numeric value for kill z.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float KillZ;
```

### bNumbnessDeath


<!-- auto-summary:fields:bNumbnessDeath -->

> **Summary.** Boolean flag for numbness death.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bNumbnessDeath;
```

### SneakingParam


<!-- auto-summary:fields:SneakingParam -->

> **Summary.** Stored sneaking param value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FSneakingParam SneakingParam;
```

Connected types: [FSneakingParam](SneakingParam.md).

### AttackID


<!-- auto-summary:fields:AttackID -->

> **Summary.** Identifier for attack.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 AttackID;
```

### OwnerSpawner


<!-- auto-summary:fields:OwnerSpawner -->

> **Summary.** Spawner that owns this enemy.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIASpawnBase* OwnerSpawner;
```

Connected types: [AMIASpawnBase](MIASpawnBase.md).

### TargetPointActor


<!-- auto-summary:fields:TargetPointActor -->

> **Summary.** Reference to the target point actor object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AActor* TargetPointActor;
```

### EnemyController


<!-- auto-summary:fields:EnemyController -->

> **Summary.** Reference to the enemy controller object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAEnemyAIController* EnemyController;
```

Connected types: [AMIAEnemyAIController](MIAEnemyAIController.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIASpawnBase](MIASpawnBase.md) | Input | [EventSpawnEnemyActor / SpawnedActor](MIASpawnBase.md#fn-eventspawnenemyactor) |
| [AMIASpawnBase](MIASpawnBase.md) | Input | [KillEnemy / Actor](MIASpawnBase.md#fn-killenemy) |
| [AMIASpawnBase](MIASpawnBase.md) | property | `SpawnEnemies` |
| [AMIASpawnBase](MIASpawnBase.md) | property | `SpawnedList` |
| [AMIASpawnReinforce](MIASpawnReinforce.md) | property | `RareEnemy` |
| [UMIABattleFunctionLibrary](MIABattleFunctionLibrary.md) | Input | [CalcDamageFromEnemy / Attacker](MIABattleFunctionLibrary.md#fn-calcdamagefromenemy) |
| [UMIASpawnManager](MIASpawnManager.md) | Input | [EnemyWasInvited / Enemy](MIASpawnManager.md#fn-enemywasinvited) |
| [UMIASpawnManager](MIASpawnManager.md) | property | `HidedEnemies` |
| [UMIAWallCrawlerComponent](MIAWallCrawlerComponent.md) | property | `CharacterOwner` |
