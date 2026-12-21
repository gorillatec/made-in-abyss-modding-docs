# UMIACaptureCharaWidget

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Displays or manages capture chara interface elements; extends pause user widget.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIACaptureCharaWidget">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIACaptureCharaWidget : public UPauseUserWidget
```

## Inheritance and interfaces

- [UPauseUserWidget](PauseUserWidget.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetGenericCharaCapture](#fn-setgenericcharacapture) | Blueprint implementation event; callable |
| [GetRuckId](#fn-getruckid) | pure |

<a id="fn-setgenericcharacapture"></a>
### SetGenericCharaCapture


<!-- auto-summary:methods:SetGenericCharaCapture -->

> **Summary.** Sets or updates generic chara capture.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool SetGenericCharaCapture(const FMIACharacterAppearance InAppearance, const FMIAEquipCostume InCostume, const TArray<int32>& InParts, const bool bIsPlayer, const bool bIsLoad, const EWhistleRank InWhistleRank, const bool bInSecondWhistle, const bool bInRoomWear);
```

**Target:** a live `UMIACaptureCharaWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InAppearance` | Input | `const FMIACharacterAppearance` | [FMIACharacterAppearance](MIACharacterAppearance.md) |
| `InCostume` | Input | `const FMIAEquipCostume` | [FMIAEquipCostume](MIAEquipCostume.md) |
| `InParts` | Input | `const TArray<int32>&` | — |
| `bIsPlayer` | Input | `const bool` | — |
| `bIsLoad` | Input | `const bool` | — |
| `InWhistleRank` | Input | `const EWhistleRank` | [EWhistleRank](EWhistleRank.md) |
| `bInSecondWhistle` | Input | `const bool` | — |
| `bInRoomWear` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getruckid"></a>
### GetRuckId


<!-- auto-summary:methods:GetRuckId -->

> **Summary.** Returns ruck id.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetRuckId(const FMIAEquipCostume InCostume) const;
```

**Target:** a live `UMIACaptureCharaWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InCostume` | Input | `const FMIAEquipCostume` | [FMIAEquipCostume](MIAEquipCostume.md) |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### CaptureCharacter


<!-- auto-summary:fields:CaptureCharacter -->

> **Summary.** Reference to the capture character object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIACaptureCharacter* CaptureCharacter;
```

Connected types: [AMIACaptureCharacter](MIACaptureCharacter.md).

### ArrangementIndex


<!-- auto-summary:fields:ArrangementIndex -->

> **Summary.** Position of arrangement in its collection.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ArrangementIndex;
```
