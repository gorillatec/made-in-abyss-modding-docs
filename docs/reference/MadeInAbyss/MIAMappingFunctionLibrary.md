# UMIAMappingFunctionLibrary

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides reusable mapping helper functions; extends blueprint function library.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAMappingFunctionLibrary">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAMappingFunctionLibrary : public UBlueprintFunctionLibrary
```

## Inheritance and interfaces

- `UBlueprintFunctionLibrary` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [RemoveStamp](#fn-removestamp) | callable; static |
| [RemoveEventMarkingPoint](#fn-removeeventmarkingpoint) | callable; static |
| [MarkAllGimmicksForDebug](#fn-markallgimmicksfordebug) | callable; static; world context |
| [IsVisibleMarkingPoint](#fn-isvisiblemarkingpoint) | pure; static; world context |
| [IsMarkedPoint2](#fn-ismarkedpoint2) | pure; static; world context |
| [IsEventMarkingPoint](#fn-iseventmarkingpoint) | callable; static |
| [GetStampNum](#fn-getstampnum) | pure; static |
| [GetMarkingPointType](#fn-getmarkingpointtype) | callable; static |
| [GetMarkingPointsForMiniMap](#fn-getmarkingpointsforminimap) | callable; static; world context |
| [GetMarkingPointsForDetailMap](#fn-getmarkingpointsfordetailmap) | callable; static; world context |
| [GetMarkingPoints](#fn-getmarkingpoints) | callable; static; world context |
| [AddStamp](#fn-addstamp) | callable; static |
| [AddEventMarkingPoint](#fn-addeventmarkingpoint) | callable; static |

<a id="fn-removestamp"></a>
### RemoveStamp


<!-- auto-summary:methods:RemoveStamp -->

> **Summary.** Removes stamp.

```cpp
UFUNCTION(BlueprintCallable)
static void RemoveStamp(const int32 Index);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-removeeventmarkingpoint"></a>
### RemoveEventMarkingPoint


<!-- auto-summary:methods:RemoveEventMarkingPoint -->

> **Summary.** Remove all matching pairs while preserving order.

```cpp
UFUNCTION(BlueprintCallable)
static void RemoveEventMarkingPoint(const int32 EventId, const int32 SubIndex);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `EventId` | Input | `const int32` | — |
| `SubIndex` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-markallgimmicksfordebug"></a>
### MarkAllGimmicksForDebug


<!-- auto-summary:methods:MarkAllGimmicksForDebug -->

> **Summary.** Uses the Gimmick actor tag and the current map.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static void MarkAllGimmicksForDebug(const UObject* WorldContextObject);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isvisiblemarkingpoint"></a>
### IsVisibleMarkingPoint


<!-- auto-summary:methods:IsVisibleMarkingPoint -->

> **Summary.** Marks the supplied point visible in the SDK preview.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure, meta=(WorldContext="WorldContextObject"))
static void IsVisibleMarkingPoint(const UObject* WorldContextObject, const FMIAMarkingPointInfo& MarkingPoint, bool& bVisible);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `MarkingPoint` | Input | `const FMIAMarkingPointInfo&` | [FMIAMarkingPointInfo](MIAMarkingPointInfo.md) |
| `bVisible` | Output reference | `bool&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ismarkedpoint2"></a>
### IsMarkedPoint2


<!-- auto-summary:methods:IsMarkedPoint2 -->

> **Summary.** Determines marker visibility and writes its icon and location outputs.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure, meta=(WorldContext="WorldContextObject"))
static void IsMarkedPoint2(const UObject* WorldContextObject, const FMIAMarkingPointInfo& MarkingPoint, bool& bVisible, int32& IconId, FVector& Location);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `MarkingPoint` | Input | `const FMIAMarkingPointInfo&` | [FMIAMarkingPointInfo](MIAMarkingPointInfo.md) |
| `bVisible` | Output reference | `bool&` | — |
| `IconId` | Output reference | `int32&` | — |
| `Location` | Output reference | `FVector&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-iseventmarkingpoint"></a>
### IsEventMarkingPoint


<!-- auto-summary:methods:IsEventMarkingPoint -->

> **Summary.** Tests membership by event and subindex.

```cpp
UFUNCTION(BlueprintCallable)
static bool IsEventMarkingPoint(const int32 EventId, const int32 SubIndex);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `EventId` | Input | `const int32` | — |
| `SubIndex` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getstampnum"></a>
### GetStampNum


<!-- auto-summary:methods:GetStampNum -->

> **Summary.** Returns stamp num.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static void GetStampNum(bool& bAddable, int32& Num, int32& Max);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bAddable` | Output reference | `bool&` | — |
| `Num` | Output reference | `int32&` | — |
| `Max` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmarkingpointtype"></a>
### GetMarkingPointType


<!-- auto-summary:methods:GetMarkingPointType -->

> **Summary.** Returns marking point type.

```cpp
UFUNCTION(BlueprintCallable)
static void GetMarkingPointType(const FMIAMarkingPointInfo& MarkingPoint, EMappingPointType& PointType);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MarkingPoint` | Input | `const FMIAMarkingPointInfo&` | [FMIAMarkingPointInfo](MIAMarkingPointInfo.md) |
| `PointType` | Output reference | `EMappingPointType&` | [EMappingPointType](EMappingPointType.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmarkingpointsforminimap"></a>
### GetMarkingPointsForMiniMap


<!-- auto-summary:methods:GetMarkingPointsForMiniMap -->

> **Summary.** Returns marking points for mini map.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static void GetMarkingPointsForMiniMap(const UObject* WorldContextObject, const int32 MapId, const bool bEdge, TArray<FMIAMarkingPointInfo>& MarkingPoints);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `MapId` | Input | `const int32` | — |
| `bEdge` | Input | `const bool` | — |
| `MarkingPoints` | Output reference | `TArray<FMIAMarkingPointInfo>&` | [FMIAMarkingPointInfo](MIAMarkingPointInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmarkingpointsfordetailmap"></a>
### GetMarkingPointsForDetailMap


<!-- auto-summary:methods:GetMarkingPointsForDetailMap -->

> **Summary.** Returns marking points for detail map.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static void GetMarkingPointsForDetailMap(const UObject* WorldContextObject, const int32 MapId, TArray<FMIAMarkingPointInfo>& MarkingPoints);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `MapId` | Input | `const int32` | — |
| `MarkingPoints` | Output reference | `TArray<FMIAMarkingPointInfo>&` | [FMIAMarkingPointInfo](MIAMarkingPointInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmarkingpoints"></a>
### GetMarkingPoints


<!-- auto-summary:methods:GetMarkingPoints -->

> **Summary.** Writes marking points output values.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static void GetMarkingPoints(const UObject* WorldContextObject, const int32 MapId, const bool bUndiscoveredMapChange, TArray<FMIAMarkingPointInfo>& MarkingPoints);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `MapId` | Input | `const int32` | — |
| `bUndiscoveredMapChange` | Input | `const bool` | — |
| `MarkingPoints` | Output reference | `TArray<FMIAMarkingPointInfo>&` | [FMIAMarkingPointInfo](MIAMarkingPointInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addstamp"></a>
### AddStamp


<!-- auto-summary:methods:AddStamp -->

> **Summary.** Adds stamp.

```cpp
UFUNCTION(BlueprintCallable)
static void AddStamp(int32& Index, const int32 MapId, const FVector& Location, const EMappingStampType StampType);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Output reference | `int32&` | — |
| `MapId` | Input | `const int32` | — |
| `Location` | Input | `const FVector&` | — |
| `StampType` | Input | `const EMappingStampType` | [EMappingStampType](EMappingStampType.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addeventmarkingpoint"></a>
### AddEventMarkingPoint


<!-- auto-summary:methods:AddEventMarkingPoint -->

> **Summary.** Deduplicates by event and subindex across maps.

```cpp
UFUNCTION(BlueprintCallable)
static void AddEventMarkingPoint(const EMappingEventType EventType, const int32 EventId, const int32 SubIndex, const int32 MapId, const FVector Location, const bool bShowLocation, const int32 QuestId);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `EventType` | Input | `const EMappingEventType` | [EMappingEventType](EMappingEventType.md) |
| `EventId` | Input | `const int32` | — |
| `SubIndex` | Input | `const int32` | — |
| `MapId` | Input | `const int32` | — |
| `Location` | Input | `const FVector` | — |
| `bShowLocation` | Input | `const bool` | — |
| `QuestId` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
