# UMIABTS_PlayerNearlyTimer

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines bts player nearly timer gameplay or editor data and behavior; extends bt service.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIABTS_PlayerNearlyTimer">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIABTS_PlayerNearlyTimer : public UBTService
```

## Inheritance and interfaces

- `UBTService` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### NearlyDistance


<!-- auto-summary:fields:NearlyDistance -->

> **Summary.** Spatial limit or size for nearly distance.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float NearlyDistance;
```

### bDistance2D


<!-- auto-summary:fields:bDistance2D -->

> **Summary.** Boolean flag for distance2 d.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bDistance2D;
```

### bIncludeCapsuleRadius


<!-- auto-summary:fields:bIncludeCapsuleRadius -->

> **Summary.** Boolean flag for include capsule radius.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIncludeCapsuleRadius;
```

### TimerKey


<!-- auto-summary:fields:TimerKey -->

> **Summary.** Stored timer key value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FBlackboardKeySelector TimerKey;
```
