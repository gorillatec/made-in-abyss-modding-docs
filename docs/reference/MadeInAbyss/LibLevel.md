# ULibLevel

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.LibLevel">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API ULibLevel : public UBlueprintFunctionLibrary
```

## Inheritance and interfaces

- `UBlueprintFunctionLibrary` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetSubLevelVisible](#fn-setsublevelvisible) | callable; static; world context |
| [LevelInitialize](#fn-levelinitialize) | callable; static; world context |
| [GetMapIdByName](#fn-getmapidbyname) | callable; static; world context |
| [GetLevelNmae](#fn-getlevelnmae) | pure; static |
| [GetAngelScriptLevel](#fn-getangelscriptlevel) | callable; static |

<a id="fn-setsublevelvisible"></a>
### SetSubLevelVisible

Header line 16 · C++ access: `public` · callable; static; world context

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
static void SetSubLevelVisible(const UObject* WorldContext, const FName LevelName, const bool bVisible);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContext` | Input | `const UObject*` | — |
| `LevelName` | Input | `const FName` | — |
| `bVisible` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-levelinitialize"></a>
### LevelInitialize

Header line 19 · C++ access: `public` · callable; static; world context

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
static void LevelInitialize(const UObject* WorldContext);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContext` | Input | `const UObject*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmapidbyname"></a>
### GetMapIdByName

Header line 22 · C++ access: `public` · callable; static; world context

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
static int32 GetMapIdByName(const UObject* WorldContext);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContext` | Input | `const UObject*` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getlevelnmae"></a>
### GetLevelNmae

Header line 25 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static FName GetLevelNmae(const int32 MapNo);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MapNo` | Input | `const int32` | — |
| Return value | Output | `FName` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getangelscriptlevel"></a>
### GetAngelScriptLevel

Header line 28 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void GetAngelScriptLevel(EMIAErrorCodeEnum& OutPin, AMIAAngelScriptLevel*& Level);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OutPin` | Output reference | `EMIAErrorCodeEnum&` | [EMIAErrorCodeEnum](EMIAErrorCodeEnum.md) |
| `Level` | Output reference | `AMIAAngelScriptLevel*&` | [AMIAAngelScriptLevel](MIAAngelScriptLevel.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
