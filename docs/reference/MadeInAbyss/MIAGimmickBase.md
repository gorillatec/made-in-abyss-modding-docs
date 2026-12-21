# AMIAGimmickBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGimmickBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAGimmickBase : public AActor, public IGameplayTagAssetInterface, public IButtonPartsInterface
```

## Inheritance and interfaces

- `AActor` (engine/external)
- `IGameplayTagAssetInterface` (engine/external)
- [IButtonPartsInterface](ButtonPartsInterface.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [UpdateButtonHelp](#fn-updatebuttonhelp) | overridable native event; callable |
| [TurnActorToSelfWhileMoving](#fn-turnactortoselfwhilemoving) | callable |
| [TurnActorToSelf](#fn-turnactortoself) | callable |
| [Stop](#fn-stop) | overridable native event; callable |
| [SetHide](#fn-sethide) | callable |
| [SetDisable](#fn-setdisable) | callable |
| [SetBusy](#fn-setbusy) | callable |
| [RemoveGameplayTags](#fn-removegameplaytags) | callable |
| [RemoveGameplayTag](#fn-removegameplaytag) | callable |
| [OnTurnActor](#fn-onturnactor) | overridable native event; callable |
| [OnMoveActor](#fn-onmoveactor) | overridable native event; callable |
| [OnHiddenInGame](#fn-onhiddeningame) | Blueprint implementation event; callable |
| [OnChangeSignificance](#fn-onchangesignificance) | overridable native event; callable |
| [MoveActor](#fn-moveactor) | callable |
| [IsInteractableNow](#fn-isinteractablenow) | overridable native event; callable |
| [IsInteractable](#fn-isinteractable) | overridable native event; pure |
| [IsBusy](#fn-isbusy) | pure |
| [Interact](#fn-interact) | overridable native event; callable |
| [InitializeOnLoaded](#fn-initializeonloaded) | Blueprint implementation event; callable |
| [HasRequiredItem](#fn-hasrequireditem) | pure |
| [GetOwnedGameplayTags](#fn-getownedgameplaytags) | pure |
| [GetMappingPointType](#fn-getmappingpointtype) | overridable native event; pure |
| [GetGimmickParameter](#fn-getgimmickparameter) | overridable native event; pure (UE4 const/output rule) |
| [DisableInteraction](#fn-disableinteraction) | callable |
| [CheckAutoDestroy](#fn-checkautodestroy) | overridable native event; callable |
| [CancelHold](#fn-cancelhold) | overridable native event; callable |
| [AddGameplayTags](#fn-addgameplaytags) | callable |
| [AddGameplayTag](#fn-addgameplaytag) | callable |
| [HasMatchingGameplayTag](#fn-hasmatchinggameplaytag) | pure (UE4 const/output rule) |
| [HasAnyMatchingGameplayTags](#fn-hasanymatchinggameplaytags) | pure (UE4 const/output rule) |
| [HasAllMatchingGameplayTags](#fn-hasallmatchinggameplaytags) | pure (UE4 const/output rule) |

<a id="fn-updatebuttonhelp"></a>
### UpdateButtonHelp

Header line 70 · C++ access: `public` · overridable native event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void UpdateButtonHelp(bool bBusy, bool bHide);
```

**Target:** a live `AMIAGimmickBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bBusy` | Input | `bool` | — |
| `bHide` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-turnactortoselfwhilemoving"></a>
### TurnActorToSelfWhileMoving

Header line 73 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void TurnActorToSelfWhileMoving(AActor* Actor, UObject* SelfObject, const FVector& MoveTo, float Time, float TurnRate);
```

**Target:** a live `AMIAGimmickBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Actor` | Input | `AActor*` | — |
| `SelfObject` | Input | `UObject*` | — |
| `MoveTo` | Input | `const FVector&` | — |
| `Time` | Input | `float` | — |
| `TurnRate` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-turnactortoself"></a>
### TurnActorToSelf

Header line 76 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void TurnActorToSelf(AActor* Actor, UObject* SelfObject, float Time, float TurnRate);
```

**Target:** a live `AMIAGimmickBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Actor` | Input | `AActor*` | — |
| `SelfObject` | Input | `UObject*` | — |
| `Time` | Input | `float` | — |
| `TurnRate` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-stop"></a>
### Stop

Header line 79 · C++ access: `public` · overridable native event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool Stop(AActor* Actor);
```

**Target:** a live `AMIAGimmickBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Actor` | Input | `AActor*` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-sethide"></a>
### SetHide

Header line 82 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetHide(bool bHide);
```

**Target:** a live `AMIAGimmickBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bHide` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setdisable"></a>
### SetDisable

Header line 85 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetDisable(bool bDisable);
```

**Target:** a live `AMIAGimmickBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bDisable` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setbusy"></a>
### SetBusy

Header line 88 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetBusy(bool bBusy);
```

**Target:** a live `AMIAGimmickBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bBusy` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-removegameplaytags"></a>
### RemoveGameplayTags

Header line 91 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void RemoveGameplayTags(const FGameplayTagContainer& TagContainer);
```

**Target:** a live `AMIAGimmickBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TagContainer` | Input | `const FGameplayTagContainer&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-removegameplaytag"></a>
### RemoveGameplayTag

Header line 94 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void RemoveGameplayTag(FGameplayTag Tag);
```

**Target:** a live `AMIAGimmickBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tag` | Input | `FGameplayTag` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onturnactor"></a>
### OnTurnActor

Header line 97 · C++ access: `public` · overridable native event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnTurnActor(AActor* Actor, const FRotator& FromRotation, const FRotator& ToRotation, float Time, float TurnRate);
```

**Target:** a live `AMIAGimmickBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Actor` | Input | `AActor*` | — |
| `FromRotation` | Input | `const FRotator&` | — |
| `ToRotation` | Input | `const FRotator&` | — |
| `Time` | Input | `float` | — |
| `TurnRate` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onmoveactor"></a>
### OnMoveActor

Header line 100 · C++ access: `public` · overridable native event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnMoveActor(AActor* Actor, const FVector& FromLocation, const FVector& ToLocation, float Time);
```

**Target:** a live `AMIAGimmickBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Actor` | Input | `AActor*` | — |
| `FromLocation` | Input | `const FVector&` | — |
| `ToLocation` | Input | `const FVector&` | — |
| `Time` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onhiddeningame"></a>
### OnHiddenInGame

Header line 103 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnHiddenInGame(bool bNewHidden);
```

**Target:** a live `AMIAGimmickBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bNewHidden` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onchangesignificance"></a>
### OnChangeSignificance

Header line 106 · C++ access: `public` · overridable native event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnChangeSignificance(EGimmickSignificanceLevel Significance);
```

**Target:** a live `AMIAGimmickBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Significance` | Input | `EGimmickSignificanceLevel` | [EGimmickSignificanceLevel](EGimmickSignificanceLevel.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-moveactor"></a>
### MoveActor

Header line 109 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void MoveActor(FVector& ToLocation, AActor* Actor, UObject* SelfObject, float Distance, float Time);
```

**Target:** a live `AMIAGimmickBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ToLocation` | Output reference | `FVector&` | — |
| `Actor` | Input | `AActor*` | — |
| `SelfObject` | Input | `UObject*` | — |
| `Distance` | Input | `float` | — |
| `Time` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isinteractablenow"></a>
### IsInteractableNow

Header line 112 · C++ access: `public` · overridable native event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool IsInteractableNow(AActor* Actor, EGimmickInput gimmickInput);
```

**Target:** a live `AMIAGimmickBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Actor` | Input | `AActor*` | — |
| `gimmickInput` | Input | `EGimmickInput` | [EGimmickInput](EGimmickInput.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isinteractable"></a>
### IsInteractable

Header line 115 · C++ access: `public` · overridable native event; pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent, BlueprintPure)
bool IsInteractable(EGimmickInput gimmickInput) const;
```

**Target:** a live `AMIAGimmickBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `gimmickInput` | Input | `EGimmickInput` | [EGimmickInput](EGimmickInput.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isbusy"></a>
### IsBusy

Header line 118 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsBusy() const;
```

**Target:** a live `AMIAGimmickBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-interact"></a>
### Interact

Header line 121 · C++ access: `public` · overridable native event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool Interact(AActor* Actor, EGimmickInput gimmickInput);
```

**Target:** a live `AMIAGimmickBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Actor` | Input | `AActor*` | — |
| `gimmickInput` | Input | `EGimmickInput` | [EGimmickInput](EGimmickInput.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initializeonloaded"></a>
### InitializeOnLoaded

Header line 124 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void InitializeOnLoaded(const bool bLoaded);
```

**Target:** a live `AMIAGimmickBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bLoaded` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-hasrequireditem"></a>
### HasRequiredItem

Header line 127 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
void HasRequiredItem(EItemKind RequiredKind, int32 RequiredId, int32 AlternateId, bool& bFound, int32& FoundId) const;
```

**Target:** a live `AMIAGimmickBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `RequiredKind` | Input | `EItemKind` | [EItemKind](EItemKind.md) |
| `RequiredId` | Input | `int32` | — |
| `AlternateId` | Input | `int32` | — |
| `bFound` | Output reference | `bool&` | — |
| `FoundId` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getownedgameplaytags"></a>
### GetOwnedGameplayTags

Header line 130 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
void GetOwnedGameplayTags(FGameplayTagContainer& TagContainer) const;
```

**Target:** a live `AMIAGimmickBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TagContainer` | Output reference | `FGameplayTagContainer&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmappingpointtype"></a>
### GetMappingPointType

Header line 133 · C++ access: `public` · overridable native event; pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent, BlueprintPure)
EMappingPointType GetMappingPointType() const;
```

**Target:** a live `AMIAGimmickBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `EMappingPointType` | [EMappingPointType](EMappingPointType.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getgimmickparameter"></a>
### GetGimmickParameter

Header line 136 · C++ access: `public` · overridable native event; pure (UE4 const/output rule)

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
float GetGimmickParameter(int32 ParameterId) const;
```

**Target:** a live `AMIAGimmickBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ParameterId` | Input | `int32` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-disableinteraction"></a>
### DisableInteraction

Header line 139 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void DisableInteraction();
```

**Target:** a live `AMIAGimmickBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-checkautodestroy"></a>
### CheckAutoDestroy

Header line 142 · C++ access: `public` · overridable native event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool CheckAutoDestroy(const TArray<AMIAGimmickBase*>& Gimmicks, float deltaTime);
```

**Target:** a live `AMIAGimmickBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Gimmicks` | Input | `const TArray<AMIAGimmickBase*>&` | [AMIAGimmickBase](MIAGimmickBase.md) |
| `deltaTime` | Input | `float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-cancelhold"></a>
### CancelHold

Header line 145 · C++ access: `public` · overridable native event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool CancelHold(AActor* Actor, EGimmickInput gimmickInput);
```

**Target:** a live `AMIAGimmickBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Actor` | Input | `AActor*` | — |
| `gimmickInput` | Input | `EGimmickInput` | [EGimmickInput](EGimmickInput.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addgameplaytags"></a>
### AddGameplayTags

Header line 148 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void AddGameplayTags(const FGameplayTagContainer& TagContainer);
```

**Target:** a live `AMIAGimmickBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TagContainer` | Input | `const FGameplayTagContainer&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addgameplaytag"></a>
### AddGameplayTag

Header line 151 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void AddGameplayTag(FGameplayTag Tag);
```

**Target:** a live `AMIAGimmickBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tag` | Input | `FGameplayTag` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-hasmatchinggameplaytag"></a>
### HasMatchingGameplayTag

Header line 156 · C++ access: `public` · pure (UE4 const/output rule)

```cpp
UFUNCTION(BlueprintCallable)
bool HasMatchingGameplayTag(FGameplayTag TagToCheck) const override PURE_VIRTUAL(HasMatchingGameplayTag, return false;);
```

**Target:** a live `AMIAGimmickBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TagToCheck` | Input | `FGameplayTag` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-hasanymatchinggameplaytags"></a>
### HasAnyMatchingGameplayTags

Header line 159 · C++ access: `public` · pure (UE4 const/output rule)

```cpp
UFUNCTION(BlueprintCallable)
bool HasAnyMatchingGameplayTags(const FGameplayTagContainer& TagContainer) const override PURE_VIRTUAL(HasAnyMatchingGameplayTags, return false;);
```

**Target:** a live `AMIAGimmickBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TagContainer` | Input | `const FGameplayTagContainer&` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-hasallmatchinggameplaytags"></a>
### HasAllMatchingGameplayTags

Header line 162 · C++ access: `public` · pure (UE4 const/output rule)

```cpp
UFUNCTION(BlueprintCallable)
bool HasAllMatchingGameplayTags(const FGameplayTagContainer& TagContainer) const override PURE_VIRTUAL(HasAllMatchingGameplayTags, return false;);
```

**Target:** a live `AMIAGimmickBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TagContainer` | Input | `const FGameplayTagContainer&` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### GimmickId

Header line 23 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 GimmickId;
```

### bInteractable

Header line 26 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bInteractable;
```

### bUseActivate

Header line 29 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bUseActivate;
```

### bUseAltAction

Header line 32 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bUseAltAction;
```

### bUseSpAction

Header line 35 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bUseSpAction;
```

### bAllowAutoDestroy

Header line 38 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bAllowAutoDestroy;
```

### bGimmickSerializable

Header line 41 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bGimmickSerializable;
```

### bGimmickMarkable

Header line 44 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bGimmickMarkable;
```

### MappingPointType

Header line 47 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMappingPointType MappingPointType;
```

Connected types: [EMappingPointType](EMappingPointType.md).

### GimmickIndex

Header line 50 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 GimmickIndex;
```

### LureItemID

Header line 53 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 LureItemID;
```

### InvitationTime

Header line 56 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float InvitationTime;
```

### IgnoreBusyCheckTags

Header line 59 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayTagContainer IgnoreBusyCheckTags;
```

### bUseSignificance

Header line 62 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bUseSignificance;
```

### DefaultSignificance

Header line 65 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EGimmickSignificanceLevel DefaultSignificance;
```

Connected types: [EGimmickSignificanceLevel](EGimmickSignificanceLevel.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAHoldingItemBase](MIAHoldingItemBase.md) | Input | [BP_OnGot / gotGimmick](MIAHoldingItemBase.md#fn-bp_ongot) |
| [AMIAHoldingItemWithAsyncLoadBase](MIAHoldingItemWithAsyncLoadBase.md) | property | `WantSpawnGimmickClass` |
| [AMIAPlayerBase](MIAPlayerBase.md) | Input | [SetRopeInteractingGimmick / Gimmick](MIAPlayerBase.md#fn-setropeinteractinggimmick) |
| [AMIAPlayerBase](MIAPlayerBase.md) | property | `RopeInteractingGimmick` |
| [AMIAPlayerBase](MIAPlayerBase.md) | returns | [GetRopeInteractingGimmick](MIAPlayerBase.md#fn-getropeinteractinggimmick) |
| [AMIAProjectileBase](MIAProjectileBase.md) | property | `SpawnGimmickClass` |
| [FMIAHoldingItemPutInfo](MIAHoldingItemPutInfo.md) | property | `PutGimmickClass` |
| [FMIAMarkingPointInfo](MIAMarkingPointInfo.md) | property | `Gimmick` |
| [UMIAGA_Player_FishingBase](MIAGA_Player_FishingBase.md) | property | `RefGimmick` |
| [UMIAGA_Player_HakenSet](MIAGA_Player_HakenSet.md) | property | `RefGimmick` |
| [UMIAGA_Player_RopeClimbBase](MIAGA_Player_RopeClimbBase.md) | Input | [BP_CheckLineTrace / hookedGimmick](MIAGA_Player_RopeClimbBase.md#fn-bp_checklinetrace) |
| [UMIAGA_Player_RopeClimbBase](MIAGA_Player_RopeClimbBase.md) | property | `RefHookedGimmick` |
| [UMIAGA_Player_RopeClimb_StartTop](MIAGA_Player_RopeClimb_StartTop.md) | property | `RefHookedGimmick` |
| [UMIAGimmickFunctionLibrary](MIAGimmickFunctionLibrary.md) | Input | [AddGimmick / Gimmick](MIAGimmickFunctionLibrary.md#fn-addgimmick) |
| [UMIAGimmickFunctionLibrary](MIAGimmickFunctionLibrary.md) | Output reference | [GetGimmicksForDetailMap / Gimmicks](MIAGimmickFunctionLibrary.md#fn-getgimmicksfordetailmap) |
| [UMIAGimmickFunctionLibrary](MIAGimmickFunctionLibrary.md) | Output reference | [GetGimmicksForHeightMap / Gimmicks](MIAGimmickFunctionLibrary.md#fn-getgimmicksforheightmap) |
| [UMIAGimmickFunctionLibrary](MIAGimmickFunctionLibrary.md) | Output reference | [GetGimmicksToMark / Gimmicks](MIAGimmickFunctionLibrary.md#fn-getgimmickstomark) |
| [UMIAGimmickInteractionComponent](MIAGimmickInteractionComponent.md) | Input | [AddGimmick / Gimmick](MIAGimmickInteractionComponent.md#fn-addgimmick) |
| [UMIAGimmickInteractionComponent](MIAGimmickInteractionComponent.md) | property | `AdditionalGimmicks` |
| [UMIAGimmickInteractionComponent](MIAGimmickInteractionComponent.md) | property | `CurrentGimmick` |
| [UMIAGimmickInteractionComponent](MIAGimmickInteractionComponent.md) | property | `InteractableGimmicks` |
| [UMIAGimmickInteractionComponent](MIAGimmickInteractionComponent.md) | returns | [GetCurrentGimmick](MIAGimmickInteractionComponent.md#fn-getcurrentgimmick) |
| [UMIAGimmickManagerComponent](MIAGimmickManagerComponent.md) | Input | [RegisterGimmick / Gimmick](MIAGimmickManagerComponent.md#fn-registergimmick) |
| [UMIAGimmickManagerComponent](MIAGimmickManagerComponent.md) | Input | [UnregisterGimmick / Gimmick](MIAGimmickManagerComponent.md#fn-unregistergimmick) |
| [UMIAGimmickManagerComponent](MIAGimmickManagerComponent.md) | property | `Gimmicks` |
| [UMIAPlayerInterface](MIAPlayerInterface.md) | returns | [GetCurrentInteractingGimmick](MIAPlayerInterface.md#fn-getcurrentinteractinggimmick) |
| [UMIASeekerInterface](MIASeekerInterface.md) | Input | [OnGot / gotGimmick](MIASeekerInterface.md#fn-ongot) |
| [UMIASetupItemManager](MIASetupItemManager.md) | Input | [AddGimmickItem / Gimmick](MIASetupItemManager.md#fn-addgimmickitem) |
| [UMIASetupItemManager](MIASetupItemManager.md) | Input | [RemoveGimmickItem / Gimmick](MIASetupItemManager.md#fn-removegimmickitem) |
| [UMIASetupItemManager](MIASetupItemManager.md) | property | `GimmickItemInfos` |
| [UMIASpawnManager](MIASpawnManager.md) | Input | [RemoveLureItem / Item](MIASpawnManager.md#fn-removelureitem) |
| [UMIASpawnManager](MIASpawnManager.md) | property | `SmokeCandles` |
