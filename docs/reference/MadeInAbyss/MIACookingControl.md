# UMIACookingControl

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines cooking control gameplay or editor data and behavior.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIACookingControl">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIACookingControl : public UObject
```

## Inheritance and interfaces

- `UObject` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [IsReleasedRecipe](#fn-isreleasedrecipe) | pure |
| [Initialize](#fn-initialize) | callable |
| [GetRecoverySubgaugeInfo](#fn-getrecoverysubgaugeinfo) | callable |
| [GetRecoveryLifeInfo](#fn-getrecoverylifeinfo) | callable |
| [GetRecipetList](#fn-getrecipetlist) | pure |

<a id="fn-isreleasedrecipe"></a>
### IsReleasedRecipe


<!-- auto-summary:methods:IsReleasedRecipe -->

> **Summary.** Checks whether the record has been released recipe.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsReleasedRecipe(const int32 ID) const;
```

**Target:** a live `UMIACookingControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initialize"></a>
### Initialize


<!-- auto-summary:methods:Initialize -->

> **Summary.** Initializes the cooking control state.

```cpp
UFUNCTION(BlueprintCallable)
void Initialize(UMIACharacterStatus* InStatus, const bool bInIsAbys);
```

**Target:** a live `UMIACookingControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InStatus` | Input | `UMIACharacterStatus*` | [UMIACharacterStatus](MIACharacterStatus.md) |
| `bInIsAbys` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getrecoverysubgaugeinfo"></a>
### GetRecoverySubgaugeInfo


<!-- auto-summary:methods:GetRecoverySubgaugeInfo -->

> **Summary.** Only satiety and stamina contribute subgauge recovery.

```cpp
UFUNCTION(BlueprintCallable)
void GetRecoverySubgaugeInfo(const FMIACookingRecipeInfo Info, const ECharaStatusKind Kind, float& Value, float& Rate, float& Predict);
```

**Target:** a live `UMIACookingControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Info` | Input | `const FMIACookingRecipeInfo` | [FMIACookingRecipeInfo](MIACookingRecipeInfo.md) |
| `Kind` | Input | `const ECharaStatusKind` | [ECharaStatusKind](ECharaStatusKind.md) |
| `Value` | Output reference | `float&` | — |
| `Rate` | Output reference | `float&` | — |
| `Predict` | Output reference | `float&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getrecoverylifeinfo"></a>
### GetRecoveryLifeInfo


<!-- auto-summary:methods:GetRecoveryLifeInfo -->

> **Summary.** Writes the value, value, rate.

```cpp
UFUNCTION(BlueprintCallable)
void GetRecoveryLifeInfo(const FMIACookingRecipeInfo Info, float& Value, float& MaxValue, float& Rate, float& Predict);
```

**Target:** a live `UMIACookingControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Info` | Input | `const FMIACookingRecipeInfo` | [FMIACookingRecipeInfo](MIACookingRecipeInfo.md) |
| `Value` | Output reference | `float&` | — |
| `MaxValue` | Output reference | `float&` | — |
| `Rate` | Output reference | `float&` | — |
| `Predict` | Output reference | `float&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getrecipetlist"></a>
### GetRecipetList


<!-- auto-summary:methods:GetRecipetList -->

> **Summary.** Returns result.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
TArray<int32> GetRecipetList() const;
```

**Target:** a live `UMIACookingControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `TArray<int32>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### RecipeReleaseFlags


<!-- auto-summary:fields:RecipeReleaseFlags -->

> **Summary.** Collection of recipe release flags values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> RecipeReleaseFlags;
```
