# UModularCharaSettingFunctionLibrary

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides reusable modular chara setting helper functions; extends blueprint function library.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.ModularCharaSettingFunctionLibrary">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UModularCharaSettingFunctionLibrary : public UBlueprintFunctionLibrary
```

## Inheritance and interfaces

- `UBlueprintFunctionLibrary` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [GetOptionPartsArrayString](#fn-getoptionpartsarraystring) | callable; static |
| [GetEquipCostumeStructString](#fn-getequipcostumestructstring) | callable; static |
| [GetAppearanceStructString](#fn-getappearancestructstring) | callable; static |
| [ExportCSVFromLines](#fn-exportcsvfromlines) | callable; static |

<a id="fn-getoptionpartsarraystring"></a>
### GetOptionPartsArrayString


<!-- auto-summary:methods:GetOptionPartsArrayString -->

> **Summary.** Returns option parts array string data or state.

```cpp
UFUNCTION(BlueprintCallable)
static FString GetOptionPartsArrayString(const TArray<int32>& Parts);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Parts` | Input | `const TArray<int32>&` | — |
| Return value | Output | `FString` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getequipcostumestructstring"></a>
### GetEquipCostumeStructString


<!-- auto-summary:methods:GetEquipCostumeStructString -->

> **Summary.** Returns equip costume struct string data or state.

```cpp
UFUNCTION(BlueprintCallable)
static FString GetEquipCostumeStructString(const FMIAEquipCostume Costume);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Costume` | Input | `const FMIAEquipCostume` | [FMIAEquipCostume](MIAEquipCostume.md) |
| Return value | Output | `FString` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getappearancestructstring"></a>
### GetAppearanceStructString


<!-- auto-summary:methods:GetAppearanceStructString -->

> **Summary.** Returns appearance struct string data or state.

```cpp
UFUNCTION(BlueprintCallable)
static FString GetAppearanceStructString(const FMIACharacterAppearance Appearance);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Appearance` | Input | `const FMIACharacterAppearance` | [FMIACharacterAppearance](MIACharacterAppearance.md) |
| Return value | Output | `FString` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-exportcsvfromlines"></a>
### ExportCSVFromLines


<!-- auto-summary:methods:ExportCSVFromLines -->

> **Summary.** Performs export csv from lines using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
static bool ExportCSVFromLines(const TArray<FString>& CSVLines, const FString& Filename);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `CSVLines` | Input | `const TArray<FString>&` | — |
| `Filename` | Input | `const FString&` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
