# UMIAAsyncLoadModularCharacter

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAAsyncLoadModularCharacter">Open this type in the interactive class reference</a>

```cpp
class UMIAAsyncLoadModularCharacter : public UBlueprintAsyncActionBase
```

## Inheritance and interfaces

- `UBlueprintAsyncActionBase` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [AsyncChangeWhistle](#fn-asyncchangewhistle) | callable; static; world context |
| [AsyncChangePartsMesh](#fn-asyncchangepartsmesh) | callable; static; world context |
| [AsyncChangeCostumeById](#fn-asyncchangecostumebyid) | callable; static; world context |

<a id="fn-asyncchangewhistle"></a>
### AsyncChangeWhistle

Header line 24 · C++ access: `public` · callable; static; world context

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static UMIAAsyncLoadModularCharacter* AsyncChangeWhistle(UObject* WorldContextObject, UMIAModularCharacterComponent* modCharaComp, EWhistleRank whistleRank, bool bSecondWhistle);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `UObject*` | — |
| `modCharaComp` | Input | `UMIAModularCharacterComponent*` | [UMIAModularCharacterComponent](MIAModularCharacterComponent.md) |
| `whistleRank` | Input | `EWhistleRank` | [EWhistleRank](EWhistleRank.md) |
| `bSecondWhistle` | Input | `bool` | — |
| Return value | Output | `UMIAAsyncLoadModularCharacter*` | [UMIAAsyncLoadModularCharacter](MIAAsyncLoadModularCharacter.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-asyncchangepartsmesh"></a>
### AsyncChangePartsMesh

Header line 27 · C++ access: `public` · callable; static; world context

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static UMIAAsyncLoadModularCharacter* AsyncChangePartsMesh(UObject* WorldContextObject, UMIAModularCharacterComponent* modCharaComp, const FMIACharacterAppearance Appearance, FMIAEquipCostume Costume, TArray<int32> miscAdditionalParts, bool inbNamed, bool inbRoomwear, EWhistleRank whistleRank, bool bSecondWhistle);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `UObject*` | — |
| `modCharaComp` | Input | `UMIAModularCharacterComponent*` | [UMIAModularCharacterComponent](MIAModularCharacterComponent.md) |
| `Appearance` | Input | `const FMIACharacterAppearance` | [FMIACharacterAppearance](MIACharacterAppearance.md) |
| `Costume` | Input | `FMIAEquipCostume` | [FMIAEquipCostume](MIAEquipCostume.md) |
| `miscAdditionalParts` | Input | `TArray<int32>` | — |
| `inbNamed` | Input | `bool` | — |
| `inbRoomwear` | Input | `bool` | — |
| `whistleRank` | Input | `EWhistleRank` | [EWhistleRank](EWhistleRank.md) |
| `bSecondWhistle` | Input | `bool` | — |
| Return value | Output | `UMIAAsyncLoadModularCharacter*` | [UMIAAsyncLoadModularCharacter](MIAAsyncLoadModularCharacter.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-asyncchangecostumebyid"></a>
### AsyncChangeCostumeById

Header line 30 · C++ access: `public` · callable; static; world context

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static UMIAAsyncLoadModularCharacter* AsyncChangeCostumeById(UObject* WorldContextObject, UMIAModularCharacterComponent* modCharaComp, const ECostumePart costumePart, int32 PartsId);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `UObject*` | — |
| `modCharaComp` | Input | `UMIAModularCharacterComponent*` | [UMIAModularCharacterComponent](MIAModularCharacterComponent.md) |
| `costumePart` | Input | `const ECostumePart` | [ECostumePart](ECostumePart.md) |
| `PartsId` | Input | `int32` | — |
| Return value | Output | `UMIAAsyncLoadModularCharacter*` | [UMIAAsyncLoadModularCharacter](MIAAsyncLoadModularCharacter.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Completed

Header line 19 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAAsyncLoadModularCharacterDelegate Completed;
```

Connected types: [FMIAAsyncLoadModularCharacterDelegate](MIAAsyncLoadModularCharacterDelegateDelegate.md).
