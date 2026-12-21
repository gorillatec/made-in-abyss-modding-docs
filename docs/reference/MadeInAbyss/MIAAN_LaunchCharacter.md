# UMIAAN_LaunchCharacter

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines an launch character gameplay or editor data and behavior; extends anim notify.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAAN_LaunchCharacter">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAAN_LaunchCharacter : public UAnimNotify
```

## Inheritance and interfaces

- `UAnimNotify` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### LaunchDirectionLS


<!-- auto-summary:fields:LaunchDirectionLS -->

> **Summary.** Vector value for launch direction ls.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector LaunchDirectionLS;
```

### LaunchPower


<!-- auto-summary:fields:LaunchPower -->

> **Summary.** Numeric value for launch power.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LaunchPower;
```

### bXYOverride


<!-- auto-summary:fields:bXYOverride -->

> **Summary.** Boolean flag for xy override.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bXYOverride;
```

### bZOverride


<!-- auto-summary:fields:bZOverride -->

> **Summary.** Boolean flag for z override.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bZOverride;
```
