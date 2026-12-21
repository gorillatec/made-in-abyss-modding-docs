# UMIACharacterInterface

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Interface · MadeInAbyss** · Source header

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

Header line 25 · C++ access: `public` · overridable native event; callable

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

Header line 28 · C++ access: `public` · overridable native event; callable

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

Header line 31 · C++ access: `public` · overridable native event; pure (UE4 const/output rule)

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

Header line 34 · C++ access: `public` · overridable native event; pure (UE4 const/output rule)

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

Header line 37 · C++ access: `public` · overridable native event; pure (UE4 const/output rule)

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

Header line 40 · C++ access: `public` · overridable native event; pure (UE4 const/output rule)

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

Header line 43 · C++ access: `public` · overridable native event; pure (UE4 const/output rule)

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

Header line 46 · C++ access: `public` · overridable native event; pure (UE4 const/output rule)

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

Header line 49 · C++ access: `public` · overridable native event; pure (UE4 const/output rule)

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

Header line 52 · C++ access: `public` · overridable native event; pure (UE4 const/output rule)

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

Header line 55 · C++ access: `public` · overridable native event; callable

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

Header line 58 · C++ access: `public` · overridable native event; pure (UE4 const/output rule)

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

Header line 61 · C++ access: `public` · overridable native event; pure (UE4 const/output rule)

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

Header line 64 · C++ access: `public` · overridable native event; callable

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

Header line 67 · C++ access: `public` · overridable native event; pure (UE4 const/output rule)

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

Header line 70 · C++ access: `public` · overridable native event; callable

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

Header line 73 · C++ access: `public` · overridable native event; callable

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
