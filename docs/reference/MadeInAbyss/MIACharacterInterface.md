# UMIACharacterInterface

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Interface · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines character interface gameplay or editor data and behavior; extends interface.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIACharacterInterface">Open this type in the interactive class reference</a>

```cpp
class UMIACharacterInterface : public UInterface
class IMIACharacterInterface : public IInterface
```

## Inheritance and interfaces

- `UInterface` (engine/external)
- `IInterface` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [ResetCapsuleCollision](#fn-resetcapsulecollision) | overridable native event; callable |
| [OnHit](#fn-onhit) | overridable native event; callable |
| [IsOnceOverlap](#fn-isonceoverlap) | overridable native event; pure (UE4 const/output rule) |
| [IsMoving](#fn-ismoving) | overridable native event; pure (UE4 const/output rule) |
| [IsInAir](#fn-isinair) | overridable native event; pure (UE4 const/output rule) |
| [IsIdle](#fn-isidle) | overridable native event; pure (UE4 const/output rule) |
| [IsBusy](#fn-isbusy) | overridable native event; pure (UE4 const/output rule) |
| [GetUSoundVowelComponent](#fn-getusoundvowelcomponent) | overridable native event; pure (UE4 const/output rule) |
| [GetModularCharacterComponent](#fn-getmodularcharactercomponent) | overridable native event; pure (UE4 const/output rule) |
| [GetFacialManagerComponent](#fn-getfacialmanagercomponent) | overridable native event; pure (UE4 const/output rule) |
| [GetCurrentAbility](#fn-getcurrentability) | overridable native event; callable |
| [GetCharacterStatus](#fn-getcharacterstatus) | overridable native event; pure (UE4 const/output rule) |
| [GetBloodyExpressionComponent](#fn-getbloodyexpressioncomponent) | overridable native event; pure (UE4 const/output rule) |
| [EventRespawn](#fn-eventrespawn) | overridable native event; callable |
| [CanMotionCancelNow](#fn-canmotioncancelnow) | overridable native event; pure (UE4 const/output rule) |
| [CancelAbility](#fn-cancelability) | overridable native event; callable |
| [CancelAbilities](#fn-cancelabilities) | overridable native event; callable |

<a id="fn-resetcapsulecollision"></a>
### ResetCapsuleCollision


<!-- auto-summary:methods:ResetCapsuleCollision -->

> **Summary.** Resets capsule collision to its default state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void ResetCapsuleCollision();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onhit"></a>
### OnHit


<!-- auto-summary:methods:OnHit -->

> **Summary.** Handles the hit event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnHit(AActor* DamagedActor, const FGameplayTag& AttackTag, const FHitResult& HitResult, AActor* DamageCauser, const float ActualDamage);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `DamagedActor` | Input | `AActor*` | — |
| `AttackTag` | Input | `const FGameplayTag&` | — |
| `HitResult` | Input | `const FHitResult&` | — |
| `DamageCauser` | Input | `AActor*` | — |
| `ActualDamage` | Input | `const float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isonceoverlap"></a>
### IsOnceOverlap


<!-- auto-summary:methods:IsOnceOverlap -->

> **Summary.** Reports whether once overlap is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool IsOnceOverlap() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ismoving"></a>
### IsMoving


<!-- auto-summary:methods:IsMoving -->

> **Summary.** Reports whether moving is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool IsMoving() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isinair"></a>
### IsInAir


<!-- auto-summary:methods:IsInAir -->

> **Summary.** Reports whether in air is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool IsInAir() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isidle"></a>
### IsIdle


<!-- auto-summary:methods:IsIdle -->

> **Summary.** Reports whether idle is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool IsIdle() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isbusy"></a>
### IsBusy


<!-- auto-summary:methods:IsBusy -->

> **Summary.** Reports whether busy is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool IsBusy() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getusoundvowelcomponent"></a>
### GetUSoundVowelComponent


<!-- auto-summary:methods:GetUSoundVowelComponent -->

> **Summary.** Returns u sound vowel component data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
UUSoundVowelComponent* GetUSoundVowelComponent() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `UUSoundVowelComponent*` | [UUSoundVowelComponent](../USoundPlugin/USoundVowelComponent.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmodularcharactercomponent"></a>
### GetModularCharacterComponent


<!-- auto-summary:methods:GetModularCharacterComponent -->

> **Summary.** Returns modular character component data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
UMIAModularCharacterComponent* GetModularCharacterComponent() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `UMIAModularCharacterComponent*` | [UMIAModularCharacterComponent](MIAModularCharacterComponent.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getfacialmanagercomponent"></a>
### GetFacialManagerComponent


<!-- auto-summary:methods:GetFacialManagerComponent -->

> **Summary.** Returns facial manager component data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
UMIAFacialManagerComponent* GetFacialManagerComponent() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `UMIAFacialManagerComponent*` | [UMIAFacialManagerComponent](MIAFacialManagerComponent.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrentability"></a>
### GetCurrentAbility


<!-- auto-summary:methods:GetCurrentAbility -->

> **Summary.** Returns current ability data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
UMIAGameplayAbility* GetCurrentAbility(const FGameplayTag Tag);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tag` | Input | `const FGameplayTag` | — |
| Return value | Output | `UMIAGameplayAbility*` | [UMIAGameplayAbility](MIAGameplayAbility.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcharacterstatus"></a>
### GetCharacterStatus


<!-- auto-summary:methods:GetCharacterStatus -->

> **Summary.** Returns character status data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
UMIACharacterStatus* GetCharacterStatus() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `UMIACharacterStatus*` | [UMIACharacterStatus](MIACharacterStatus.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getbloodyexpressioncomponent"></a>
### GetBloodyExpressionComponent


<!-- auto-summary:methods:GetBloodyExpressionComponent -->

> **Summary.** Returns bloody expression component data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
UMIABloodyExpressionComponent* GetBloodyExpressionComponent() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `UMIABloodyExpressionComponent*` | [UMIABloodyExpressionComponent](MIABloodyExpressionComponent.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-eventrespawn"></a>
### EventRespawn


<!-- auto-summary:methods:EventRespawn -->

> **Summary.** Handles the respawn event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void EventRespawn();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canmotioncancelnow"></a>
### CanMotionCancelNow


<!-- auto-summary:methods:CanMotionCancelNow -->

> **Summary.** Checks whether motion cancel now is allowed.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool CanMotionCancelNow() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-cancelability"></a>
### CancelAbility


<!-- auto-summary:methods:CancelAbility -->

> **Summary.** Checks whether cel ability is allowed.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void CancelAbility(const FGameplayTag Tag);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tag` | Input | `const FGameplayTag` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-cancelabilities"></a>
### CancelAbilities


<!-- auto-summary:methods:CancelAbilities -->

> **Summary.** Checks whether cel abilities is allowed.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void CancelAbilities(const FGameplayTagContainer Tags);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tags` | Input | `const FGameplayTagContainer` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIACharacterBase](MIACharacterBase.md) | inherits | parent / interface |
