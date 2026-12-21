# UInputComponentScriptMixinLibrary

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · AngelscriptCode** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FAngelscriptCode.InputComponentScriptMixinLibrary">Open this type in the interactive class reference</a>

```cpp
class UInputComponentScriptMixinLibrary : public UObject
```

## Inheritance and interfaces

- `UObject` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [BindVectorAxis](#fn-bindvectoraxis) | callable; static |
| [BindKey](#fn-bindkey) | callable; static |
| [BindChord](#fn-bindchord) | callable; static |
| [BindAxisKey](#fn-bindaxiskey) | callable; static |
| [BindAxis](#fn-bindaxis) | callable; static |
| [BindAction](#fn-bindaction) | callable; static |

<a id="fn-bindvectoraxis"></a>
### BindVectorAxis

Header line 20 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void BindVectorAxis(UInputComponent* Component, const FKey& AxisKey, const FInputVectorAxisHandlerDynamicSignature& Delegate);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Component` | Input | `UInputComponent*` | — |
| `AxisKey` | Input | `const FKey&` | — |
| `Delegate` | Input | `const FInputVectorAxisHandlerDynamicSignature&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bindkey"></a>
### BindKey

Header line 23 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void BindKey(UInputComponent* Component, const FKey& Key, TEnumAsByte<EInputEvent> KeyEvent, const FInputActionHandlerDynamicSignature& Delegate, bool bConsumeInput);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Component` | Input | `UInputComponent*` | — |
| `Key` | Input | `const FKey&` | — |
| `KeyEvent` | Input | `TEnumAsByte<EInputEvent>` | — |
| `Delegate` | Input | `const FInputActionHandlerDynamicSignature&` | — |
| `bConsumeInput` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bindchord"></a>
### BindChord

Header line 26 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void BindChord(UInputComponent* Component, const FInputChord& Chord, TEnumAsByte<EInputEvent> KeyEvent, const FInputActionHandlerDynamicSignature& Delegate);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Component` | Input | `UInputComponent*` | — |
| `Chord` | Input | `const FInputChord&` | — |
| `KeyEvent` | Input | `TEnumAsByte<EInputEvent>` | — |
| `Delegate` | Input | `const FInputActionHandlerDynamicSignature&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bindaxiskey"></a>
### BindAxisKey

Header line 29 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void BindAxisKey(UInputComponent* Component, const FName& AxisKey, const FInputAxisHandlerDynamicSignature& Delegate);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Component` | Input | `UInputComponent*` | — |
| `AxisKey` | Input | `const FName&` | — |
| `Delegate` | Input | `const FInputAxisHandlerDynamicSignature&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bindaxis"></a>
### BindAxis

Header line 32 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void BindAxis(UInputComponent* Component, const FName& AxisName, const FInputAxisHandlerDynamicSignature& Delegate);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Component` | Input | `UInputComponent*` | — |
| `AxisName` | Input | `const FName&` | — |
| `Delegate` | Input | `const FInputAxisHandlerDynamicSignature&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bindaction"></a>
### BindAction

Header line 35 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void BindAction(UInputComponent* Component, const FName& ActionName, TEnumAsByte<EInputEvent> KeyEvent, const FInputActionHandlerDynamicSignature& Delegate);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Component` | Input | `UInputComponent*` | — |
| `ActionName` | Input | `const FName&` | — |
| `KeyEvent` | Input | `TEnumAsByte<EInputEvent>` | — |
| `Delegate` | Input | `const FInputActionHandlerDynamicSignature&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
