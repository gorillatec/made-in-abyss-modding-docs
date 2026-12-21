# AUCelSceneLightActor

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines u cel scene light actor gameplay or editor data and behavior; extends actor.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.UCelSceneLightActor">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AUCelSceneLightActor : public AActor
```

## Inheritance and interfaces

- `AActor` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### SceneLightCol


<!-- auto-summary:fields:SceneLightCol -->

> **Summary.** Stored scene light col value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
FLinearColor SceneLightCol;
```

### SceneLightDir


<!-- auto-summary:fields:SceneLightDir -->

> **Summary.** Rotation value for scene light dir.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
FRotator SceneLightDir;
```

### Priority


<!-- auto-summary:fields:Priority -->

> **Summary.** Numeric value for priority.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Priority;
```

### ScalePer


<!-- auto-summary:fields:ScalePer -->

> **Summary.** Numeric value for scale per.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ScalePer;
```
