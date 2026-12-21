# AMIAAngelScriptLevel

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAAngelScriptLevel">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAAngelScriptLevel : public ALevelScriptActor
```

## Inheritance and interfaces

- `ALevelScriptActor` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [UnsetReturnPoint](#fn-unsetreturnpoint) | callable |
| [UnloadSubLevel](#fn-unloadsublevel) | callable |
| [TalkEvent](#fn-talkevent) | Blueprint implementation event; callable |
| [ShopReactionEvent](#fn-shopreactionevent) | Blueprint implementation event; callable |
| [SetReturnPoint](#fn-setreturnpoint) | callable |
| [SetPause](#fn-setpause) | Blueprint implementation event; callable |
| [SetCurseVolume](#fn-setcursevolume) | callable |
| [OverlapEvent](#fn-overlapevent) | Blueprint implementation event; callable |
| [OrthEvent](#fn-orthevent) | Blueprint implementation event; callable |
| [OnPostInitializeComponents](#fn-onpostinitializecomponents) | Blueprint implementation event; callable |
| [MiningEvent](#fn-miningevent) | Blueprint implementation event; callable |
| [LoadSubLevelCompleted](#fn-loadsublevelcompleted) | callable |
| [LeaveTerritoryEvent](#fn-leaveterritoryevent) | Blueprint implementation event; callable |
| [IsSubLevelLoaded](#fn-issublevelloaded) | callable |
| [IsShowedTutorial](#fn-isshowedtutorial) | Blueprint implementation event; callable |
| [IsMapPointActive](#fn-ismappointactive) | Blueprint implementation event; callable |
| [HideAllTalkActor](#fn-hidealltalkactor) | Blueprint implementation event; callable |
| [GetRandomMapLotNo](#fn-getrandommaplotno) | Blueprint implementation event; callable |
| [GetLightColor](#fn-getlightcolor) | callable |
| [FallingDeathEvent](#fn-fallingdeathevent) | Blueprint implementation event; callable |
| [ExtraEvent](#fn-extraevent) | Blueprint implementation event; callable |
| [EnterTerritoryEvent](#fn-enterterritoryevent) | Blueprint implementation event; callable |
| [EnemyDeathEvent](#fn-enemydeathevent) | Blueprint implementation event; callable |
| [DrawTutorial](#fn-drawtutorial) | Blueprint implementation event; callable |
| [DebugCameraAdjustment](#fn-debugcameraadjustment) | Blueprint implementation event; callable |
| [DeathEvent](#fn-deathevent) | Blueprint implementation event; callable |
| [ChangeMap](#fn-changemap) | Blueprint implementation event; callable |
| [ChangeFloor](#fn-changefloor) | Blueprint implementation event; callable |
| [CanUseBulletinShip](#fn-canusebulletinship) | callable |
| [CanFastTravel](#fn-canfasttravel) | callable |
| [AsyncLoadSubLevel](#fn-asyncloadsublevel) | callable |
| [ASRemoteEvent](#fn-asremoteevent) | callable |
| [ApplySequenceBacklogs](#fn-applysequencebacklogs) | Blueprint implementation event; callable |

<a id="fn-unsetreturnpoint"></a>
### UnsetReturnPoint

Header line 46 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void UnsetReturnPoint(const AActor* Point);
```

**Target:** a live `AMIAAngelScriptLevel` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Point` | Input | `const AActor*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-unloadsublevel"></a>
### UnloadSubLevel

Header line 49 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void UnloadSubLevel(FName LevelName);
```

**Target:** a live `AMIAAngelScriptLevel` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `LevelName` | Input | `FName` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-talkevent"></a>
### TalkEvent

Header line 52 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool TalkEvent(AActor* TalkTarget);
```

**Target:** a live `AMIAAngelScriptLevel` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TalkTarget` | Input | `AActor*` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-shopreactionevent"></a>
### ShopReactionEvent

Header line 55 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void ShopReactionEvent(const bool bIsBuy, const int32 ItemId);
```

**Target:** a live `AMIAAngelScriptLevel` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bIsBuy` | Input | `const bool` | — |
| `ItemId` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setreturnpoint"></a>
### SetReturnPoint

Header line 58 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetReturnPoint(const AActor* Point, const bool bInCanSaved, const int32 Priority);
```

**Target:** a live `AMIAAngelScriptLevel` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Point` | Input | `const AActor*` | — |
| `bInCanSaved` | Input | `const bool` | — |
| `Priority` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setpause"></a>
### SetPause

Header line 61 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void SetPause(const bool bIsPause);
```

**Target:** a live `AMIAAngelScriptLevel` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bIsPause` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setcursevolume"></a>
### SetCurseVolume

Header line 64 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetCurseVolume(const float Volume);
```

**Target:** a live `AMIAAngelScriptLevel` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Volume` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-overlapevent"></a>
### OverlapEvent

Header line 67 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool OverlapEvent(const int32 EventNo);
```

**Target:** a live `AMIAAngelScriptLevel` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `EventNo` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-orthevent"></a>
### OrthEvent

Header line 70 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OrthEvent(const int32 Point, const int32 Floor);
```

**Target:** a live `AMIAAngelScriptLevel` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Point` | Input | `const int32` | — |
| `Floor` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onpostinitializecomponents"></a>
### OnPostInitializeComponents

Header line 73 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnPostInitializeComponents();
```

**Target:** a live `AMIAAngelScriptLevel` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-miningevent"></a>
### MiningEvent

Header line 76 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool MiningEvent(const AActor* Actor, const int32 ItemId);
```

**Target:** a live `AMIAAngelScriptLevel` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Actor` | Input | `const AActor*` | — |
| `ItemId` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-loadsublevelcompleted"></a>
### LoadSubLevelCompleted

Header line 80 · C++ access: `protected` · callable

```cpp
UFUNCTION(BlueprintCallable)
void LoadSubLevelCompleted();
```

**Target:** a live `AMIAAngelScriptLevel` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-leaveterritoryevent"></a>
### LeaveTerritoryEvent

Header line 84 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void LeaveTerritoryEvent(const int32 EnemyId);
```

**Target:** a live `AMIAAngelScriptLevel` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `EnemyId` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-issublevelloaded"></a>
### IsSubLevelLoaded

Header line 87 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool IsSubLevelLoaded();
```

**Target:** a live `AMIAAngelScriptLevel` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isshowedtutorial"></a>
### IsShowedTutorial

Header line 90 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool IsShowedTutorial(const int32 ID, const bool bBusyCheck);
```

**Target:** a live `AMIAAngelScriptLevel` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `bBusyCheck` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ismappointactive"></a>
### IsMapPointActive

Header line 93 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool IsMapPointActive(const int32 MapNo, const int32 MapPoint);
```

**Target:** a live `AMIAAngelScriptLevel` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MapNo` | Input | `const int32` | — |
| `MapPoint` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-hidealltalkactor"></a>
### HideAllTalkActor

Header line 96 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void HideAllTalkActor(const bool bHide);
```

**Target:** a live `AMIAAngelScriptLevel` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bHide` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getrandommaplotno"></a>
### GetRandomMapLotNo

Header line 99 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
int32 GetRandomMapLotNo(const int32 MapNo);
```

**Target:** a live `AMIAAngelScriptLevel` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MapNo` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getlightcolor"></a>
### GetLightColor

Header line 102 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
FLinearColor GetLightColor();
```

**Target:** a live `AMIAAngelScriptLevel` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FLinearColor` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-fallingdeathevent"></a>
### FallingDeathEvent

Header line 105 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool FallingDeathEvent();
```

**Target:** a live `AMIAAngelScriptLevel` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-extraevent"></a>
### ExtraEvent

Header line 108 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool ExtraEvent(const EExEventType EventType, const int32 ID);
```

**Target:** a live `AMIAAngelScriptLevel` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `EventType` | Input | `const EExEventType` | [EExEventType](EExEventType.md) |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-enterterritoryevent"></a>
### EnterTerritoryEvent

Header line 111 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void EnterTerritoryEvent(const int32 EnemyId);
```

**Target:** a live `AMIAAngelScriptLevel` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `EnemyId` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-enemydeathevent"></a>
### EnemyDeathEvent

Header line 114 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void EnemyDeathEvent(const FName Tag, const int32 EnemyId);
```

**Target:** a live `AMIAAngelScriptLevel` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tag` | Input | `const FName` | — |
| `EnemyId` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-drawtutorial"></a>
### DrawTutorial

Header line 117 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool DrawTutorial(const int32 ID);
```

**Target:** a live `AMIAAngelScriptLevel` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-debugcameraadjustment"></a>
### DebugCameraAdjustment

Header line 120 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
FName DebugCameraAdjustment(const FVector Loc, const FRotator rot, const int32 CamNo, FVector& NewLoc, FRotator& NewRot, int32& DefCamNo);
```

**Target:** a live `AMIAAngelScriptLevel` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Loc` | Input | `const FVector` | — |
| `rot` | Input | `const FRotator` | — |
| `CamNo` | Input | `const int32` | — |
| `NewLoc` | Output reference | `FVector&` | — |
| `NewRot` | Output reference | `FRotator&` | — |
| `DefCamNo` | Output reference | `int32&` | — |
| Return value | Output | `FName` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-deathevent"></a>
### DeathEvent

Header line 123 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool DeathEvent();
```

**Target:** a live `AMIAAngelScriptLevel` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-changemap"></a>
### ChangeMap

Header line 126 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void ChangeMap(const int32 MapNo, const int32 MapPoint);
```

**Target:** a live `AMIAAngelScriptLevel` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MapNo` | Input | `const int32` | — |
| `MapPoint` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-changefloor"></a>
### ChangeFloor

Header line 129 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void ChangeFloor(const int32 Floor);
```

**Target:** a live `AMIAAngelScriptLevel` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Floor` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canusebulletinship"></a>
### CanUseBulletinShip

Header line 132 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool CanUseBulletinShip();
```

**Target:** a live `AMIAAngelScriptLevel` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canfasttravel"></a>
### CanFastTravel

Header line 135 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool CanFastTravel();
```

**Target:** a live `AMIAAngelScriptLevel` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-asyncloadsublevel"></a>
### AsyncLoadSubLevel

Header line 138 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void AsyncLoadSubLevel(FName LevelName);
```

**Target:** a live `AMIAAngelScriptLevel` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `LevelName` | Input | `FName` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-asremoteevent"></a>
### ASRemoteEvent

Header line 141 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void ASRemoteEvent(const FName EventName);
```

**Target:** a live `AMIAAngelScriptLevel` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `EventName` | Input | `const FName` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-applysequencebacklogs"></a>
### ApplySequenceBacklogs

Header line 144 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void ApplySequenceBacklogs();
```

**Target:** a live `AMIAAngelScriptLevel` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### bIsPlayEvent

Header line 17 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsPlayEvent;
```

### bStopRandomSpawn

Header line 20 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bStopRandomSpawn;
```

### bCanSaved

Header line 23 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bCanSaved;
```

### bNotSaveInEvent

Header line 26 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bNotSaveInEvent;
```

### bNotFastTravel

Header line 29 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bNotFastTravel;
```

### bUseReturnPoint

Header line 32 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bUseReturnPoint;
```

### ReturnPointList

Header line 35 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<AActor*, FMIAReturnPointInfo> ReturnPointList;
```

Connected types: [FMIAReturnPointInfo](MIAReturnPointInfo.md).

### SubLevelMap

Header line 38 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<FName, int32> SubLevelMap;
```

### CurseVolume

Header line 41 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CurseVolume;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [ULibLevel](LibLevel.md) | Output reference | [GetAngelScriptLevel / Level](LibLevel.md#fn-getangelscriptlevel) |
| [UMIASingletonObject](MIASingletonObject.md) | property | `AngelScriptLevel` |
