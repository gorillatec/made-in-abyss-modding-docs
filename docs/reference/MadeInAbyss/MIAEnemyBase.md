# AMIAEnemyBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 117 · C++ access: `public` · callable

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

Header line 120 · C++ access: `public` · callable; static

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

Header line 123 · C++ access: `public` · callable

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

Header line 127 · C++ access: `protected` · callable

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

Header line 131 · C++ access: `public` · callable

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

Header line 134 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 137 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 140 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 143 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 146 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 149 · C++ access: `public` · callable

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

Header line 153 · C++ access: `protected` · Blueprint implementation event; callable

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

Header line 156 · C++ access: `protected` · Blueprint implementation event; callable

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

Header line 159 · C++ access: `protected` · Blueprint implementation event; callable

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

Header line 162 · C++ access: `protected` · Blueprint implementation event; callable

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

Header line 166 · C++ access: `public` · callable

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

Header line 169 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 172 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 175 · C++ access: `public` · callable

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

Header line 178 · C++ access: `public` · overridable native event; callable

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

Header line 181 · C++ access: `public` · pure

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

Header line 184 · C++ access: `public` · pure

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

Header line 187 · C++ access: `public` · pure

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

Header line 190 · C++ access: `public` · pure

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

Header line 193 · C++ access: `public` · callable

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

Header line 196 · C++ access: `public` · pure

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

Header line 199 · C++ access: `public` · callable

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

Header line 202 · C++ access: `public` · callable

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

Header line 205 · C++ access: `public` · pure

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

Header line 208 · C++ access: `public` · pure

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

Header line 211 · C++ access: `public` · pure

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

Header line 214 · C++ access: `public` · callable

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

Header line 217 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 220 · C++ access: `public` · pure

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

Header line 223 · C++ access: `public` · callable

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

Header line 34 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterVoidDelegate OnPreDisappearDelegate;
```

Connected types: [FMIACharacterVoidDelegate](MIACharacterVoidDelegateDelegate.md).

### DeadAsset

Header line 37 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* DeadAsset;
```

### NumbnessDeadAsset

Header line 40 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* NumbnessDeadAsset;
```

### DeadAssetQTE

Header line 43 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* DeadAssetQTE;
```

### EnemySoundAsset

Header line 46 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
USoundCue* EnemySoundAsset;
```

### DamageFromPickel

Header line 49 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
USoundCue* DamageFromPickel;
```

### DamageFromMachete

Header line 52 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
USoundCue* DamageFromMachete;
```

### DamageFromGun

Header line 55 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
USoundCue* DamageFromGun;
```

### DamageFromBow

Header line 58 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
USoundCue* DamageFromBow;
```

### DamageFromReg

Header line 61 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
USoundCue* DamageFromReg;
```

### BloodyEffectParticle

Header line 64 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UParticleSystem* BloodyEffectParticle;
```

### EnemyId

Header line 67 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 EnemyId;
```

### PlateOffsetZ

Header line 70 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float PlateOffsetZ;
```

### SpawnCheckRadius

Header line 73 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SpawnCheckRadius;
```

### Rank

Header line 76 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMonsterRank Rank;
```

Connected types: [EMonsterRank](EMonsterRank.md).

### bEnableGauge

Header line 79 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bEnableGauge;
```

### bInitializedHPGauge

Header line 82 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bInitializedHPGauge;
```

### bEndOfDeath

Header line 85 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bEndOfDeath;
```

### bKilledByPlayer

Header line 88 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bKilledByPlayer;
```

### KilledWeapon

Header line 91 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EWeaponKind KilledWeapon;
```

Connected types: [EWeaponKind](EWeaponKind.md).

### KillZ

Header line 94 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float KillZ;
```

### bNumbnessDeath

Header line 97 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bNumbnessDeath;
```

### SneakingParam

Header line 100 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FSneakingParam SneakingParam;
```

Connected types: [FSneakingParam](SneakingParam.md).

### AttackID

Header line 103 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 AttackID;
```

### OwnerSpawner

Header line 106 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIASpawnBase* OwnerSpawner;
```

Connected types: [AMIASpawnBase](MIASpawnBase.md).

### TargetPointActor

Header line 109 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AActor* TargetPointActor;
```

### EnemyController

Header line 112 · C++ `public` · read/write in Blueprint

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
