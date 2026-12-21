# UPlayerControllerInputScriptMixinLibrary

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · AngelscriptCode** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FAngelscriptCode.PlayerControllerInputScriptMixinLibrary">Open this type in the interactive class reference</a>

```cpp
class UPlayerControllerInputScriptMixinLibrary : public UObject
```

## Inheritance and interfaces

- `UObject` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [PushInputComponent](#fn-pushinputcomponent) | callable; static |
| [PopInputComponent](#fn-popinputcomponent) | callable; static |
| [GetPlayerInput](#fn-getplayerinput) | callable; static |

<a id="fn-pushinputcomponent"></a>
### PushInputComponent

Header line 16 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void PushInputComponent(APlayerController* PlayerController, UInputComponent* Component);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `PlayerController` | Input | `APlayerController*` | — |
| `Component` | Input | `UInputComponent*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-popinputcomponent"></a>
### PopInputComponent

Header line 19 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void PopInputComponent(APlayerController* PlayerController, UInputComponent* Component);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `PlayerController` | Input | `APlayerController*` | — |
| `Component` | Input | `UInputComponent*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getplayerinput"></a>
### GetPlayerInput

Header line 22 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static UPlayerInput* GetPlayerInput(APlayerController* PlayerController);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `PlayerController` | Input | `APlayerController*` | — |
| Return value | Output | `UPlayerInput*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
