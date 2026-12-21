# UMIABTS_FindTerritoryTarget

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines bts find territory target gameplay or editor data and behavior; extends bt service.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIABTS_FindTerritoryTarget">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIABTS_FindTerritoryTarget : public UBTService
```

## Inheritance and interfaces

- `UBTService` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### bPlayerOnly


<!-- auto-summary:fields:bPlayerOnly -->

> **Summary.** Boolean flag for player only.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bPlayerOnly;
```

### RadiusMin


<!-- auto-summary:fields:RadiusMin -->

> **Summary.** Numeric value for radius min.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RadiusMin;
```

### RadiusMax


<!-- auto-summary:fields:RadiusMax -->

> **Summary.** Numeric value for radius max.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RadiusMax;
```

### HalfAngle


<!-- auto-summary:fields:HalfAngle -->

> **Summary.** Numeric value for half angle.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float HalfAngle;
```

### BackWeight


<!-- auto-summary:fields:BackWeight -->

> **Summary.** Numeric value for back weight.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float BackWeight;
```

### RetargetWeight


<!-- auto-summary:fields:RetargetWeight -->

> **Summary.** Numeric value for retarget weight.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RetargetWeight;
```

### RadiusOffset


<!-- auto-summary:fields:RadiusOffset -->

> **Summary.** Spatial value for radius offset.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RadiusOffset;
```

### Observed


<!-- auto-summary:fields:Observed -->

> **Summary.** Stored observed value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FBlackboardKeySelector Observed;
```

### ServiceIndex


<!-- auto-summary:fields:ServiceIndex -->

> **Summary.** Position of service in its collection.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ServiceIndex;
```
