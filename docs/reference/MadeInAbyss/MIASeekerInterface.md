# UMIASeekerInterface

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Interface · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASeekerInterface">Open this type in the interactive class reference</a>

```cpp
class UMIASeekerInterface : public UInterface
class IMIASeekerInterface : public IInterface
```

## Inheritance and interfaces

- `UInterface` (engine/external)
- `IInterface` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [ToStandOnGround](#fn-tostandonground) | overridable native event; callable |
| [OnGot](#fn-ongot) | overridable native event; callable |
| [GetWeightRate](#fn-getweightrate) | overridable native event; pure (UE4 const/output rule) |
| [GetWalkBlendSpaceWeightRate](#fn-getwalkblendspaceweightrate) | overridable native event; pure (UE4 const/output rule) |
| [GetMoveVectorScale](#fn-getmovevectorscale) | overridable native event; pure (UE4 const/output rule) |
| [GetMeleeAttackParamFromTag](#fn-getmeleeattackparamfromtag) | overridable native event; pure (UE4 const/output rule) |
| [GetLoadedLayeredBlend](#fn-getloadedlayeredblend) | overridable native event; callable |
| [GetInputMoveVector](#fn-getinputmovevector) | overridable native event; pure (UE4 const/output rule) |
| [GetInputMoveAxis](#fn-getinputmoveaxis) | overridable native event; pure (UE4 const/output rule) |
| [GetGender](#fn-getgender) | overridable native event; pure (UE4 const/output rule) |
| [GetCurrentMeleeAttackParam](#fn-getcurrentmeleeattackparam) | overridable native event; pure (UE4 const/output rule) |
| [GetCurrentMaxWeight](#fn-getcurrentmaxweight) | overridable native event; pure (UE4 const/output rule) |
| [GetCurrentLoadedLayeredBlend](#fn-getcurrentloadedlayeredblend) | overridable native event; callable |
| [GetCurrentIdleBlendSpace](#fn-getcurrentidleblendspace) | overridable native event; callable |
| [GetCurrentHitStopParam](#fn-getcurrenthitstopparam) | overridable native event; pure (UE4 const/output rule) |
| [GetCurrentAttackId](#fn-getcurrentattackid) | overridable native event; pure (UE4 const/output rule) |
| [GetCharacterAttribute](#fn-getcharacterattribute) | overridable native event; pure (UE4 const/output rule) |
| [GetAnimPlayRate](#fn-getanimplayrate) | overridable native event; pure (UE4 const/output rule) |

<a id="fn-tostandonground"></a>
### ToStandOnGround

Header line 25 · C++ access: `public` · overridable native event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void ToStandOnGround(float checkFloorDist);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `checkFloorDist` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ongot"></a>
### OnGot

Header line 28 · C++ access: `public` · overridable native event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnGot(AMIAGimmickBase* gotGimmick);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `gotGimmick` | Input | `AMIAGimmickBase*` | [AMIAGimmickBase](MIAGimmickBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getweightrate"></a>
### GetWeightRate

Header line 31 · C++ access: `public` · overridable native event; pure (UE4 const/output rule)

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
float GetWeightRate() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getwalkblendspaceweightrate"></a>
### GetWalkBlendSpaceWeightRate

Header line 34 · C++ access: `public` · overridable native event; pure (UE4 const/output rule)

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
float GetWalkBlendSpaceWeightRate() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmovevectorscale"></a>
### GetMoveVectorScale

Header line 37 · C++ access: `public` · overridable native event; pure (UE4 const/output rule)

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void GetMoveVectorScale(float& outForLockOn, float& outForRopingLR, float& outForOther) const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `outForLockOn` | Output reference | `float&` | — |
| `outForRopingLR` | Output reference | `float&` | — |
| `outForOther` | Output reference | `float&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmeleeattackparamfromtag"></a>
### GetMeleeAttackParamFromTag

Header line 40 · C++ access: `public` · overridable native event; pure (UE4 const/output rule)

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
FMIASeekerAttackParam GetMeleeAttackParamFromTag(const FGameplayTag& AttackTag) const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `AttackTag` | Input | `const FGameplayTag&` | — |
| Return value | Output | `FMIASeekerAttackParam` | [FMIASeekerAttackParam](MIASeekerAttackParam.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getloadedlayeredblend"></a>
### GetLoadedLayeredBlend

Header line 43 · C++ access: `public` · overridable native event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
FMIASeekerLoadedLayeredBlend GetLoadedLayeredBlend(const FGameplayTag& ItemTag);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemTag` | Input | `const FGameplayTag&` | — |
| Return value | Output | `FMIASeekerLoadedLayeredBlend` | [FMIASeekerLoadedLayeredBlend](MIASeekerLoadedLayeredBlend.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getinputmovevector"></a>
### GetInputMoveVector

Header line 46 · C++ access: `public` · overridable native event; pure (UE4 const/output rule)

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
FVector GetInputMoveVector() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getinputmoveaxis"></a>
### GetInputMoveAxis

Header line 49 · C++ access: `public` · overridable native event; pure (UE4 const/output rule)

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
FVector2D GetInputMoveAxis() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FVector2D` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getgender"></a>
### GetGender

Header line 52 · C++ access: `public` · overridable native event; pure (UE4 const/output rule)

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
EGender GetGender() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `EGender` | [EGender](EGender.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrentmeleeattackparam"></a>
### GetCurrentMeleeAttackParam

Header line 55 · C++ access: `public` · overridable native event; pure (UE4 const/output rule)

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
FMIASeekerAttackParam GetCurrentMeleeAttackParam() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FMIASeekerAttackParam` | [FMIASeekerAttackParam](MIASeekerAttackParam.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrentmaxweight"></a>
### GetCurrentMaxWeight

Header line 58 · C++ access: `public` · overridable native event; pure (UE4 const/output rule)

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
float GetCurrentMaxWeight(bool bModifiedValue) const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bModifiedValue` | Input | `bool` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrentloadedlayeredblend"></a>
### GetCurrentLoadedLayeredBlend

Header line 61 · C++ access: `public` · overridable native event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
FMIASeekerLoadedLayeredBlend GetCurrentLoadedLayeredBlend();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FMIASeekerLoadedLayeredBlend` | [FMIASeekerLoadedLayeredBlend](MIASeekerLoadedLayeredBlend.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrentidleblendspace"></a>
### GetCurrentIdleBlendSpace

Header line 64 · C++ access: `public` · overridable native event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
UBlendSpace1D* GetCurrentIdleBlendSpace();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `UBlendSpace1D*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrenthitstopparam"></a>
### GetCurrentHitStopParam

Header line 67 · C++ access: `public` · overridable native event; pure (UE4 const/output rule)

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
FMIAHitStopParam GetCurrentHitStopParam() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FMIAHitStopParam` | [FMIAHitStopParam](MIAHitStopParam.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrentattackid"></a>
### GetCurrentAttackId

Header line 70 · C++ access: `public` · overridable native event; pure (UE4 const/output rule)

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
int32 GetCurrentAttackId() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcharacterattribute"></a>
### GetCharacterAttribute

Header line 73 · C++ access: `public` · overridable native event; pure (UE4 const/output rule)

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
FMIACharacterAttribute GetCharacterAttribute() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FMIACharacterAttribute` | [FMIACharacterAttribute](MIACharacterAttribute.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getanimplayrate"></a>
### GetAnimPlayRate

Header line 76 · C++ access: `public` · overridable native event; pure (UE4 const/output rule)

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
float GetAnimPlayRate() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAAICharacterBase](MIAAICharacterBase.md) | inherits | parent / interface |
| [AMIASeekerBase](MIASeekerBase.md) | inherits | parent / interface |
