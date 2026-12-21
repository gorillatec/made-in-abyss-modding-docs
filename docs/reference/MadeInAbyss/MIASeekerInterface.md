# UMIASeekerInterface

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Interface · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines seeker interface gameplay or editor data and behavior; extends interface.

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


<!-- auto-summary:methods:ToStandOnGround -->

> **Summary.** Performs to stand on ground using supplied game state.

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


<!-- auto-summary:methods:OnGot -->

> **Summary.** Handles the got event.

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


<!-- auto-summary:methods:GetWeightRate -->

> **Summary.** Returns weight rate data or state.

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


<!-- auto-summary:methods:GetWalkBlendSpaceWeightRate -->

> **Summary.** Returns walk blend space weight rate data or state.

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


<!-- auto-summary:methods:GetMoveVectorScale -->

> **Summary.** Writes out for lock on, out for roping lr output values.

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


<!-- auto-summary:methods:GetMeleeAttackParamFromTag -->

> **Summary.** Returns melee attack param from tag data or state.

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


<!-- auto-summary:methods:GetLoadedLayeredBlend -->

> **Summary.** Returns loaded layered blend data or state.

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


<!-- auto-summary:methods:GetInputMoveVector -->

> **Summary.** Returns input move vector data or state.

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


<!-- auto-summary:methods:GetInputMoveAxis -->

> **Summary.** Returns input move axis data or state.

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


<!-- auto-summary:methods:GetGender -->

> **Summary.** Returns gender data or state.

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


<!-- auto-summary:methods:GetCurrentMeleeAttackParam -->

> **Summary.** Returns current melee attack param data or state.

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


<!-- auto-summary:methods:GetCurrentMaxWeight -->

> **Summary.** Returns current max weight data or state.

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


<!-- auto-summary:methods:GetCurrentLoadedLayeredBlend -->

> **Summary.** Returns current loaded layered blend data or state.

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


<!-- auto-summary:methods:GetCurrentIdleBlendSpace -->

> **Summary.** Returns current idle blend space data or state.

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


<!-- auto-summary:methods:GetCurrentHitStopParam -->

> **Summary.** Returns current hit stop param data or state.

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


<!-- auto-summary:methods:GetCurrentAttackId -->

> **Summary.** Returns current attack identifier data or state.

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


<!-- auto-summary:methods:GetCharacterAttribute -->

> **Summary.** Returns character attribute data or state.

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


<!-- auto-summary:methods:GetAnimPlayRate -->

> **Summary.** Returns anim play rate data or state.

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
