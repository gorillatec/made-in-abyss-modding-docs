# UPlayerInputScriptMixinLibrary

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · AngelscriptCode** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FAngelscriptCode.PlayerInputScriptMixinLibrary">Open this type in the interactive class reference</a>

```cpp
class UPlayerInputScriptMixinLibrary : public UObject
```

## Inheritance and interfaces

- `UObject` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetMouseSensitivity](#fn-setmousesensitivity) | callable; static |
| [RemoveAxisMapping](#fn-removeaxismapping) | callable; static |
| [RemoveActionMapping](#fn-removeactionmapping) | callable; static |
| [InvertAxis](#fn-invertaxis) | callable; static |
| [GetMouseSensitivityY](#fn-getmousesensitivityy) | callable; static |
| [GetMouseSensitivityX](#fn-getmousesensitivityx) | callable; static |
| [GetKeysForAxis](#fn-getkeysforaxis) | callable; static |
| [GetKeysForAction](#fn-getkeysforaction) | callable; static |
| [GetEngineDefinedAxisMappings](#fn-getenginedefinedaxismappings) | callable; static |
| [GetEngineDefinedActionMappings](#fn-getenginedefinedactionmappings) | callable; static |
| [ForceRebuildingKeyMaps](#fn-forcerebuildingkeymaps) | callable; static |
| [AddAxisMapping](#fn-addaxismapping) | callable; static |
| [AddActionMapping](#fn-addactionmapping) | callable; static |

<a id="fn-setmousesensitivity"></a>
### SetMouseSensitivity

Header line 16 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void SetMouseSensitivity(UPlayerInput* PlayerInput, const float Sensitivity);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `PlayerInput` | Input | `UPlayerInput*` | — |
| `Sensitivity` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-removeaxismapping"></a>
### RemoveAxisMapping

Header line 19 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void RemoveAxisMapping(UPlayerInput* PlayerInput, const FInputAxisKeyMapping& KeyMapping);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `PlayerInput` | Input | `UPlayerInput*` | — |
| `KeyMapping` | Input | `const FInputAxisKeyMapping&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-removeactionmapping"></a>
### RemoveActionMapping

Header line 22 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void RemoveActionMapping(UPlayerInput* PlayerInput, const FInputActionKeyMapping& KeyMapping);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `PlayerInput` | Input | `UPlayerInput*` | — |
| `KeyMapping` | Input | `const FInputActionKeyMapping&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-invertaxis"></a>
### InvertAxis

Header line 25 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void InvertAxis(UPlayerInput* PlayerInput, const FName AxisName);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `PlayerInput` | Input | `UPlayerInput*` | — |
| `AxisName` | Input | `const FName` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmousesensitivityy"></a>
### GetMouseSensitivityY

Header line 28 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static float GetMouseSensitivityY(UPlayerInput* PlayerInput);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `PlayerInput` | Input | `UPlayerInput*` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmousesensitivityx"></a>
### GetMouseSensitivityX

Header line 31 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static float GetMouseSensitivityX(UPlayerInput* PlayerInput);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `PlayerInput` | Input | `UPlayerInput*` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getkeysforaxis"></a>
### GetKeysForAxis

Header line 34 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static TArray<FInputAxisKeyMapping> GetKeysForAxis(UPlayerInput* PlayerInput, const FName AxisName);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `PlayerInput` | Input | `UPlayerInput*` | — |
| `AxisName` | Input | `const FName` | — |
| Return value | Output | `TArray<FInputAxisKeyMapping>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getkeysforaction"></a>
### GetKeysForAction

Header line 37 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static TArray<FInputActionKeyMapping> GetKeysForAction(UPlayerInput* PlayerInput, const FName ActionName);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `PlayerInput` | Input | `UPlayerInput*` | — |
| `ActionName` | Input | `const FName` | — |
| Return value | Output | `TArray<FInputActionKeyMapping>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getenginedefinedaxismappings"></a>
### GetEngineDefinedAxisMappings

Header line 40 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static TArray<FInputAxisKeyMapping> GetEngineDefinedAxisMappings(UPlayerInput* PlayerInput, const FName AxisName);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `PlayerInput` | Input | `UPlayerInput*` | — |
| `AxisName` | Input | `const FName` | — |
| Return value | Output | `TArray<FInputAxisKeyMapping>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getenginedefinedactionmappings"></a>
### GetEngineDefinedActionMappings

Header line 43 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static TArray<FInputActionKeyMapping> GetEngineDefinedActionMappings(UPlayerInput* PlayerInput, const FName ActionName);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `PlayerInput` | Input | `UPlayerInput*` | — |
| `ActionName` | Input | `const FName` | — |
| Return value | Output | `TArray<FInputActionKeyMapping>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-forcerebuildingkeymaps"></a>
### ForceRebuildingKeyMaps

Header line 46 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void ForceRebuildingKeyMaps(UPlayerInput* PlayerInput, const bool bRestoreDefaults);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `PlayerInput` | Input | `UPlayerInput*` | — |
| `bRestoreDefaults` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addaxismapping"></a>
### AddAxisMapping

Header line 49 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void AddAxisMapping(UPlayerInput* PlayerInput, const FInputAxisKeyMapping& KeyMapping);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `PlayerInput` | Input | `UPlayerInput*` | — |
| `KeyMapping` | Input | `const FInputAxisKeyMapping&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addactionmapping"></a>
### AddActionMapping

Header line 52 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void AddActionMapping(UPlayerInput* PlayerInput, const FInputActionKeyMapping& KeyMapping);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `PlayerInput` | Input | `UPlayerInput*` | — |
| `KeyMapping` | Input | `const FInputActionKeyMapping&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
