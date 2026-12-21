# UMIASkillFunctionLibrary

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASkillFunctionLibrary">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIASkillFunctionLibrary : public UBlueprintFunctionLibrary
```

## Inheritance and interfaces

- `UBlueprintFunctionLibrary` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [ReflectSkillEffect](#fn-reflectskilleffect) | callable; static; world context |
| [GetSkillKindIconId](#fn-getskillkindiconid) | callable; static |
| [ConvertWeaponKind2SkillSubCate](#fn-convertweaponkind2skillsubcate) | callable; static |
| [ConvertWeaponKind2SkillKind](#fn-convertweaponkind2skillkind) | callable; static |

<a id="fn-reflectskilleffect"></a>
### ReflectSkillEffect

Header line 18 · C++ access: `public` · callable; static; world context

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static void ReflectSkillEffect(const UObject* WorldContextObject, const ESkillEffectKind Effect, const bool bIsAbyss);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `Effect` | Input | `const ESkillEffectKind` | [ESkillEffectKind](ESkillEffectKind.md) |
| `bIsAbyss` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getskillkindiconid"></a>
### GetSkillKindIconId

Header line 21 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void GetSkillKindIconId(const ESkillKind Kind, const int32 Rank, int32& IconId, bool& bShowRank);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const ESkillKind` | [ESkillKind](ESkillKind.md) |
| `Rank` | Input | `const int32` | — |
| `IconId` | Output reference | `int32&` | — |
| `bShowRank` | Output reference | `bool&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-convertweaponkind2skillsubcate"></a>
### ConvertWeaponKind2SkillSubCate

Header line 24 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static ESkillSubCategory ConvertWeaponKind2SkillSubCate(const EWeaponKind WpKind);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WpKind` | Input | `const EWeaponKind` | [EWeaponKind](EWeaponKind.md) |
| Return value | Output | `ESkillSubCategory` | [ESkillSubCategory](ESkillSubCategory.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-convertweaponkind2skillkind"></a>
### ConvertWeaponKind2SkillKind

Header line 27 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static ESkillKind ConvertWeaponKind2SkillKind(const EWeaponKind WpKind);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WpKind` | Input | `const EWeaponKind` | [EWeaponKind](EWeaponKind.md) |
| Return value | Output | `ESkillKind` | [ESkillKind](ESkillKind.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
