# UAssetManagerMixinLibrary

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · AngelscriptCode** · Source header

<!-- auto-summary:class -->

> **Summary.** AngelScript helpers for Unreal primary-asset IDs, objects, lists and type metadata.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FAngelscriptCode.AssetManagerMixinLibrary">Open this type in the interactive class reference</a>

```cpp
class UAssetManagerMixinLibrary : public UObject
```

## Inheritance and interfaces

- `UObject` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [GetPrimaryAssetTypeInfoList](#fn-getprimaryassettypeinfolist) | reflection only; not declared Blueprint callable; static |
| [GetPrimaryAssetTypeInfo](#fn-getprimaryassettypeinfo) | reflection only; not declared Blueprint callable; static |
| [GetPrimaryAssetObject](#fn-getprimaryassetobject) | callable; static |
| [GetPrimaryAssetIdList](#fn-getprimaryassetidlist) | callable; static |
| [GetPrimaryAssetIdForObject](#fn-getprimaryassetidforobject) | callable; static |
| [GetPrimaryAssetDataList](#fn-getprimaryassetdatalist) | callable; static |
| [GetPrimaryAssetData](#fn-getprimaryassetdata) | callable; static |

<a id="fn-getprimaryassettypeinfolist"></a>
### GetPrimaryAssetTypeInfoList


<!-- auto-summary:methods:GetPrimaryAssetTypeInfoList -->

> **Summary.** Returns metadata for all registered primary asset types.

```cpp
UFUNCTION()
static void GetPrimaryAssetTypeInfoList(UAssetManager* AssetManager, TArray<FPrimaryAssetTypeInfo>& AssetTypeInfoList);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `AssetManager` | Input | `UAssetManager*` | — |
| `AssetTypeInfoList` | Output reference | `TArray<FPrimaryAssetTypeInfo>&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getprimaryassettypeinfo"></a>
### GetPrimaryAssetTypeInfo


<!-- auto-summary:methods:GetPrimaryAssetTypeInfo -->

> **Summary.** Returns metadata for one primary asset type.

```cpp
UFUNCTION()
static bool GetPrimaryAssetTypeInfo(UAssetManager* AssetManager, FPrimaryAssetType PrimaryAssetType, FPrimaryAssetTypeInfo& AssetTypeInfo);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `AssetManager` | Input | `UAssetManager*` | — |
| `PrimaryAssetType` | Input | `FPrimaryAssetType` | — |
| `AssetTypeInfo` | Output reference | `FPrimaryAssetTypeInfo&` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getprimaryassetobject"></a>
### GetPrimaryAssetObject


<!-- auto-summary:methods:GetPrimaryAssetObject -->

> **Summary.** Resolves a primary asset ID to its object.

```cpp
UFUNCTION(BlueprintCallable)
static UObject* GetPrimaryAssetObject(UAssetManager* AssetManager, const FPrimaryAssetId& PrimaryAssetId);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `AssetManager` | Input | `UAssetManager*` | — |
| `PrimaryAssetId` | Input | `const FPrimaryAssetId&` | — |
| Return value | Output | `UObject*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getprimaryassetidlist"></a>
### GetPrimaryAssetIdList


<!-- auto-summary:methods:GetPrimaryAssetIdList -->

> **Summary.** Returns IDs registered for one primary asset type.

```cpp
UFUNCTION(BlueprintCallable)
static bool GetPrimaryAssetIdList(UAssetManager* AssetManager, FPrimaryAssetType PrimaryAssetType, TArray<FPrimaryAssetId>& PrimaryAssetIdList);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `AssetManager` | Input | `UAssetManager*` | — |
| `PrimaryAssetType` | Input | `FPrimaryAssetType` | — |
| `PrimaryAssetIdList` | Output reference | `TArray<FPrimaryAssetId>&` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getprimaryassetidforobject"></a>
### GetPrimaryAssetIdForObject


<!-- auto-summary:methods:GetPrimaryAssetIdForObject -->

> **Summary.** Finds an object’s primary asset ID.

```cpp
UFUNCTION(BlueprintCallable)
static FPrimaryAssetId GetPrimaryAssetIdForObject(UAssetManager* AssetManager, UObject* Object);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `AssetManager` | Input | `UAssetManager*` | — |
| `Object` | Input | `UObject*` | — |
| Return value | Output | `FPrimaryAssetId` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getprimaryassetdatalist"></a>
### GetPrimaryAssetDataList


<!-- auto-summary:methods:GetPrimaryAssetDataList -->

> **Summary.** Returns data records for primary assets of one type.

```cpp
UFUNCTION(BlueprintCallable)
static bool GetPrimaryAssetDataList(UAssetManager* AssetManager, FPrimaryAssetType PrimaryAssetType, TArray<FAssetData>& AssetDataList);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `AssetManager` | Input | `UAssetManager*` | — |
| `PrimaryAssetType` | Input | `FPrimaryAssetType` | — |
| `AssetDataList` | Output reference | `TArray<FAssetData>&` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getprimaryassetdata"></a>
### GetPrimaryAssetData


<!-- auto-summary:methods:GetPrimaryAssetData -->

> **Summary.** Returns asset data registered for a primary asset ID.

```cpp
UFUNCTION(BlueprintCallable)
static bool GetPrimaryAssetData(UAssetManager* AssetManager, FPrimaryAssetId& PrimaryAssetId, FAssetData& AssetData);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `AssetManager` | Input | `UAssetManager*` | — |
| `PrimaryAssetId` | Output reference | `FPrimaryAssetId&` | — |
| `AssetData` | Output reference | `FAssetData&` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
