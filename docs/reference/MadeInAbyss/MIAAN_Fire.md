# UMIAAN_Fire

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines an fire gameplay or editor data and behavior; extends anim notify.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAAN_Fire">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAAN_Fire : public UAnimNotify
```

## Inheritance and interfaces

- `UAnimNotify` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### LaunchSocketName


<!-- auto-summary:fields:LaunchSocketName -->

> **Summary.** Stored launch socket name value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName LaunchSocketName;
```

### LaunchOffsetLocationLS


<!-- auto-summary:fields:LaunchOffsetLocationLS -->

> **Summary.** Vector value for launch offset location ls.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector LaunchOffsetLocationLS;
```

### LaunchOffsetRotationLS


<!-- auto-summary:fields:LaunchOffsetRotationLS -->

> **Summary.** Rotation value for launch offset rotation ls.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator LaunchOffsetRotationLS;
```

### LaunchActorClass


<!-- auto-summary:fields:LaunchActorClass -->

> **Summary.** Stored launch actor class value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<AActor> LaunchActorClass;
```
