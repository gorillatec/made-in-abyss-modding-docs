# ULibUtilities

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides reusable lib utilities helper functions; extends blueprint function library.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.LibUtilities">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API ULibUtilities : public UBlueprintFunctionLibrary
```

## Inheritance and interfaces

- `UBlueprintFunctionLibrary` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [UnlockAchievement](#fn-unlockachievement) | callable; static |
| [StringToGameplayTag](#fn-stringtogameplaytag) | callable; static |
| [StringTableToIndex](#fn-stringtabletoindex) | callable; static |
| [SetBitArray](#fn-setbitarray) | callable; static |
| [RInterpToQuaternion](#fn-rinterptoquaternion) | pure; static |
| [ResetCurveTableInterpMode](#fn-resetcurvetableinterpmode) | callable; static |
| [MakeBitMaskByShift](#fn-makebitmaskbyshift) | pure; static |
| [IsPCPlatform](#fn-ispcplatform) | pure; static |
| [IsHiddenEd](#fn-ishiddened) | pure; static |
| [IsGamepadBackKey](#fn-isgamepadbackkey) | pure; static |
| [IsGamepadAcceptKey](#fn-isgamepadacceptkey) | pure; static |
| [IntTableToIndex](#fn-inttabletoindex) | callable; static |
| [GetFixedMessage](#fn-getfixedmessage) | pure; static |
| [GetDamageType](#fn-getdamagetype) | callable; static |
| [GetAllActorsOfGameplayTags](#fn-getallactorsofgameplaytags) | callable; static; world context |
| [CheckBitMask](#fn-checkbitmask) | pure; static |
| [CheckBitArray](#fn-checkbitarray) | pure; static |
| [Atoi](#fn-atoi) | pure; static |
| [ActorIsAlive](#fn-actorisalive) | callable; static |
| [ActorHasTags](#fn-actorhastags) | callable; static |

<a id="fn-unlockachievement"></a>
### UnlockAchievement


<!-- auto-summary:methods:UnlockAchievement -->

> **Summary.** Handles unlock achievement.

```cpp
UFUNCTION(BlueprintCallable)
static void UnlockAchievement(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-stringtogameplaytag"></a>
### StringToGameplayTag


<!-- auto-summary:methods:StringToGameplayTag -->

> **Summary.** FName lookup requests an error for unregistered tags.

```cpp
UFUNCTION(BlueprintCallable)
static FGameplayTag StringToGameplayTag(const FString& TagString);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TagString` | Input | `const FString&` | — |
| Return value | Output | `FGameplayTag` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-stringtabletoindex"></a>
### StringTableToIndex


<!-- auto-summary:methods:StringTableToIndex -->

> **Summary.** First case-insensitive match, failure pin and index -1 on miss.

```cpp
UFUNCTION(BlueprintCallable)
static int32 StringTableToIndex(EMIAErrorCodeEnum& OutPin, const TArray<FString>& StringTable, const FString& Value);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OutPin` | Output reference | `EMIAErrorCodeEnum&` | [EMIAErrorCodeEnum](EMIAErrorCodeEnum.md) |
| `StringTable` | Input | `const TArray<FString>&` | — |
| `Value` | Input | `const FString&` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setbitarray"></a>
### SetBitArray


<!-- auto-summary:methods:SetBitArray -->

> **Summary.** Sets bit array.

```cpp
UFUNCTION(BlueprintCallable)
static TArray<uint8> SetBitArray(UPARAM(Ref) TArray<uint8>& BitArray, const int32 Index, const bool bFlag);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `BitArray` | Input reference (UPARAM Ref) | `TArray<uint8>&` | — |
| `Index` | Input | `const int32` | — |
| `bFlag` | Input | `const bool` | — |
| Return value | Output | `TArray<uint8>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-rinterptoquaternion"></a>
### RInterpToQuaternion


<!-- auto-summary:methods:RInterpToQuaternion -->

> **Summary.** Interpolate quaternions before converting back to a rotator.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static FRotator RInterpToQuaternion(const FRotator& Current, const FRotator& Target, float deltaTime, float InterpSpeed);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Current` | Input | `const FRotator&` | — |
| `Target` | Input | `const FRotator&` | — |
| `deltaTime` | Input | `float` | — |
| `InterpSpeed` | Input | `float` | — |
| Return value | Output | `FRotator` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-resetcurvetableinterpmode"></a>
### ResetCurveTableInterpMode


<!-- auto-summary:methods:ResetCurveTableInterpMode -->

> **Summary.** Resets curve table interp mode to its default state.

```cpp
UFUNCTION(BlueprintCallable)
static void ResetCurveTableInterpMode(UObject* Object, const TEnumAsByte<ERichCurveInterpMode> InterpMode);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Object` | Input | `UObject*` | — |
| `InterpMode` | Input | `const TEnumAsByte<ERichCurveInterpMode>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-makebitmaskbyshift"></a>
### MakeBitMaskByShift


<!-- auto-summary:methods:MakeBitMaskByShift -->

> **Summary.** Builds bit mask by shift.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static int32 MakeBitMaskByShift(const uint8 Shift);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Shift` | Input | `const uint8` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ispcplatform"></a>
### IsPCPlatform


<!-- auto-summary:methods:IsPCPlatform -->

> **Summary.** Checks whether the current platform is a PC.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool IsPCPlatform();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ishiddened"></a>
### IsHiddenEd


<!-- auto-summary:methods:IsHiddenEd -->

> **Summary.** Always returns false.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool IsHiddenEd(const AActor* Actor);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Actor` | Input | `const AActor*` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isgamepadbackkey"></a>
### IsGamepadBackKey


<!-- auto-summary:methods:IsGamepadBackKey -->

> **Summary.** Non-gamepad keys pass.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool IsGamepadBackKey(const FKey InKey);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InKey` | Input | `const FKey` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isgamepadacceptkey"></a>
### IsGamepadAcceptKey


<!-- auto-summary:methods:IsGamepadAcceptKey -->

> **Summary.** Non-gamepad keys pass.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool IsGamepadAcceptKey(const FKey InKey);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InKey` | Input | `const FKey` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-inttabletoindex"></a>
### IntTableToIndex


<!-- auto-summary:methods:IntTableToIndex -->

> **Summary.** Handles int table to index.

```cpp
UFUNCTION(BlueprintCallable)
static int32 IntTableToIndex(EMIAErrorCodeEnum& OutPin, const TArray<int32>& ValueTable, const int32 Value);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OutPin` | Output reference | `EMIAErrorCodeEnum&` | [EMIAErrorCodeEnum](EMIAErrorCodeEnum.md) |
| `ValueTable` | Input | `const TArray<int32>&` | — |
| `Value` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getfixedmessage"></a>
### GetFixedMessage


<!-- auto-summary:methods:GetFixedMessage -->

> **Summary.** The shipping table path and FindOrLoad policy come from the body.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static FText GetFixedMessage(const FString& InKey);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InKey` | Input | `const FString&` | — |
| Return value | Output | `FText` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getdamagetype"></a>
### GetDamageType


<!-- auto-summary:methods:GetDamageType -->

> **Summary.** 15 StaticClass calls verified by their registered names.

```cpp
UFUNCTION(BlueprintCallable)
static TSubclassOf<UMIADamageTypeBase> GetDamageType(int32 FractureSite, int32 AbnormalState);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `FractureSite` | Input | `int32` | — |
| `AbnormalState` | Input | `int32` | — |
| Return value | Output | `TSubclassOf<UMIADamageTypeBase>` | [UMIADamageTypeBase](MIADamageTypeBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getallactorsofgameplaytags"></a>
### GetAllActorsOfGameplayTags


<!-- auto-summary:methods:GetAllActorsOfGameplayTags -->

> **Summary.** Returns all actors of gameplay tags.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
static void GetAllActorsOfGameplayTags(const UObject* WorldContext, const TSubclassOf<AActor> ActorClass, const FGameplayTagContainer TagContainer, const bool bJudgeHide, TArray<AActor*>& OutActors);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContext` | Input | `const UObject*` | — |
| `ActorClass` | Input | `const TSubclassOf<AActor>` | — |
| `TagContainer` | Input | `const FGameplayTagContainer` | — |
| `bJudgeHide` | Input | `const bool` | — |
| `OutActors` | Output reference | `TArray<AActor*>&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-checkbitmask"></a>
### CheckBitMask


<!-- auto-summary:methods:CheckBitMask -->

> **Summary.** The Win64 game uses a 32-bit bit test, so the index wraps modulo 32.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool CheckBitMask(const int32 Value, const int32 Index);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Value` | Input | `const int32` | — |
| `Index` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-checkbitarray"></a>
### CheckBitArray


<!-- auto-summary:methods:CheckBitArray -->

> **Summary.** Checks bit array.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool CheckBitArray(const TArray<uint8>& BitArray, const int32 Index);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `BitArray` | Input | `const TArray<uint8>&` | — |
| `Index` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-atoi"></a>
### Atoi


<!-- auto-summary:methods:Atoi -->

> **Summary.** Converts the display string to an integer.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static int32 Atoi(FText Text);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Text` | Input | `FText` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-actorisalive"></a>
### ActorIsAlive


<!-- auto-summary:methods:ActorIsAlive -->

> **Summary.** Checks whether the supplied actor is valid and alive.

```cpp
UFUNCTION(BlueprintCallable)
static void ActorIsAlive(EMIAErrorCodeEnum& OutPin, const AActor* Actor);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OutPin` | Output reference | `EMIAErrorCodeEnum&` | [EMIAErrorCodeEnum](EMIAErrorCodeEnum.md) |
| `Actor` | Input | `const AActor*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-actorhastags"></a>
### ActorHasTags


<!-- auto-summary:methods:ActorHasTags -->

> **Summary.** First matching name succeeds.

```cpp
UFUNCTION(BlueprintCallable)
static bool ActorHasTags(const AActor* Actor, const TArray<FName> Tags);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Actor` | Input | `const AActor*` | — |
| `Tags` | Input | `const TArray<FName>` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
