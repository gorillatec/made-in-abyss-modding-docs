# UMIACharacterBlueprintLibrary

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines character blueprint library gameplay or editor data and behavior; extends blueprint function library.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIACharacterBlueprintLibrary">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIACharacterBlueprintLibrary : public UBlueprintFunctionLibrary
```

## Inheritance and interfaces

- `UBlueprintFunctionLibrary` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [GetAbyssCurseLevel](#fn-getabysscurselevel) | callable; static |
| [CopyAppearance](#fn-copyappearance) | callable; static |

<a id="fn-getabysscurselevel"></a>
### GetAbyssCurseLevel


<!-- auto-summary:methods:GetAbyssCurseLevel -->

> **Summary.** Returns the current Abyss floor as a zero-based curse level.

```cpp
UFUNCTION(BlueprintCallable)
static int32 GetAbyssCurseLevel();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-copyappearance"></a>
### CopyAppearance


<!-- auto-summary:methods:CopyAppearance -->

> **Summary.** Copies appearance.

```cpp
UFUNCTION(BlueprintCallable)
static void CopyAppearance(AActor* SourceActor, AActor* destinationActor, bool bHeadLightAsAddParts);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `SourceActor` | Input | `AActor*` | — |
| `destinationActor` | Input | `AActor*` | — |
| `bHeadLightAsAddParts` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
