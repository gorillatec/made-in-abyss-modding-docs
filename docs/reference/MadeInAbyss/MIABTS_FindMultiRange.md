# UMIABTS_FindMultiRange

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines bts find multi range gameplay or editor data and behavior; extends bt service.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIABTS_FindMultiRange">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIABTS_FindMultiRange : public UBTService
```

## Inheritance and interfaces

- `UBTService` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### bTerritoryInside


<!-- auto-summary:fields:bTerritoryInside -->

> **Summary.** Boolean flag for territory inside.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bTerritoryInside;
```

### bPlayerOnly


<!-- auto-summary:fields:bPlayerOnly -->

> **Summary.** Boolean flag for player only.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bPlayerOnly;
```

### RangeInfos


<!-- auto-summary:fields:RangeInfos -->

> **Summary.** Collection of range infos values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIADecoratorRangeInfo> RangeInfos;
```

Connected types: [FMIADecoratorRangeInfo](MIADecoratorRangeInfo.md).

### Observed


<!-- auto-summary:fields:Observed -->

> **Summary.** Stored observed value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FBlackboardKeySelector Observed;
```

### bUseTarget


<!-- auto-summary:fields:bUseTarget -->

> **Summary.** Controls whether target is used.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bUseTarget;
```

### MatchTarget


<!-- auto-summary:fields:MatchTarget -->

> **Summary.** Stored match target value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FBlackboardKeySelector MatchTarget;
```

### Target


<!-- auto-summary:fields:Target -->

> **Summary.** Reference to the target object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AActor* Target;
```

### ServiceIndex


<!-- auto-summary:fields:ServiceIndex -->

> **Summary.** Position of service in its collection.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ServiceIndex;
```
