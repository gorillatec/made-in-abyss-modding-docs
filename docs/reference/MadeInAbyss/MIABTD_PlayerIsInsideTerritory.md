# UMIABTD_PlayerIsInsideTerritory

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for btd player is inside territory.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIABTD_PlayerIsInsideTerritory">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIABTD_PlayerIsInsideTerritory : public UBTDecorator
```

## Inheritance and interfaces

- `UBTDecorator` (engine/external)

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

### RadiusOffset


<!-- auto-summary:fields:RadiusOffset -->

> **Summary.** Spatial value for radius offset.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RadiusOffset;
```

### bSkipSneakingCheck


<!-- auto-summary:fields:bSkipSneakingCheck -->

> **Summary.** Boolean flag for skip sneaking check.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bSkipSneakingCheck;
```
