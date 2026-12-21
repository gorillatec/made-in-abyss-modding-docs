# UMIAGA_Player_RopeClimbBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared ga player rope climb behavior and data; extends ga player base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_RopeClimbBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_RopeClimbBase : public UMIAGA_PlayerBase
```

## Inheritance and interfaces

- [UMIAGA_PlayerBase](MIAGA_PlayerBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [PrepareJump](#fn-preparejump) | callable |
| [OnTick](#fn-ontick) | callable |
| [OnStateStarted](#fn-onstatestarted) | callable |
| [OnStateEnded](#fn-onstateended) | callable |
| [OnAttachedHoldingItem](#fn-onattachedholdingitem) | callable |
| [BP_OnAttachedHoldingItem](#fn-bp_onattachedholdingitem) | Blueprint implementation event; callable |
| [BP_CheckLineTrace](#fn-bp_checklinetrace) | callable; world context |

<a id="fn-preparejump"></a>
### PrepareJump


<!-- auto-summary:methods:PrepareJump -->

> **Summary.** Performs prepare jump using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void PrepareJump();
```

**Target:** a live `UMIAGA_Player_RopeClimbBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ontick"></a>
### OnTick


<!-- auto-summary:methods:OnTick -->

> **Summary.** Handles the tick event.

```cpp
UFUNCTION(BlueprintCallable)
void OnTick(float deltaTime);
```

**Target:** a live `UMIAGA_Player_RopeClimbBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onstatestarted"></a>
### OnStateStarted


<!-- auto-summary:methods:OnStateStarted -->

> **Summary.** Handles the state started event.

```cpp
UFUNCTION(BlueprintCallable)
void OnStateStarted(FGameplayTagContainer Tags, FGameplayTagContainer addedTags);
```

**Target:** a live `UMIAGA_Player_RopeClimbBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tags` | Input | `FGameplayTagContainer` | — |
| `addedTags` | Input | `FGameplayTagContainer` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onstateended"></a>
### OnStateEnded


<!-- auto-summary:methods:OnStateEnded -->

> **Summary.** Handles the state ended event.

```cpp
UFUNCTION(BlueprintCallable)
void OnStateEnded(FGameplayTagContainer Tags, FGameplayTagContainer removedTags);
```

**Target:** a live `UMIAGA_Player_RopeClimbBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tags` | Input | `FGameplayTagContainer` | — |
| `removedTags` | Input | `FGameplayTagContainer` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onattachedholdingitem"></a>
### OnAttachedHoldingItem


<!-- auto-summary:methods:OnAttachedHoldingItem -->

> **Summary.** Handles the attached holding item event.

```cpp
UFUNCTION(BlueprintCallable)
void OnAttachedHoldingItem(const FMIAHoldingItemInfo& currentItemInfo, const FMIAHoldingItemInfo& prevItemInfo);
```

**Target:** a live `UMIAGA_Player_RopeClimbBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `currentItemInfo` | Input | `const FMIAHoldingItemInfo&` | [FMIAHoldingItemInfo](MIAHoldingItemInfo.md) |
| `prevItemInfo` | Input | `const FMIAHoldingItemInfo&` | [FMIAHoldingItemInfo](MIAHoldingItemInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onattachedholdingitem"></a>
### BP_OnAttachedHoldingItem


<!-- auto-summary:methods:BP_OnAttachedHoldingItem -->

> **Summary.** Performs Blueprint on attached holding item using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnAttachedHoldingItem(const FMIAHoldingItemInfo& currentItemInfo);
```

**Target:** a live `UMIAGA_Player_RopeClimbBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `currentItemInfo` | Input | `const FMIAHoldingItemInfo&` | [FMIAHoldingItemInfo](MIAHoldingItemInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_checklinetrace"></a>
### BP_CheckLineTrace


<!-- auto-summary:methods:BP_CheckLineTrace -->

> **Summary.** Performs Blueprint check line trace using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
bool BP_CheckLineTrace(const UObject* WorldContext, AActor* playerActor, AMIAGimmickBase* hookedGimmick, const EMIAKaginematsuArrowType arrowType);
```

**Target:** a live `UMIAGA_Player_RopeClimbBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContext` | Input | `const UObject*` | — |
| `playerActor` | Input | `AActor*` | — |
| `hookedGimmick` | Input | `AMIAGimmickBase*` | [AMIAGimmickBase](MIAGimmickBase.md) |
| `arrowType` | Input | `const EMIAKaginematsuArrowType` | [EMIAKaginematsuArrowType](EMIAKaginematsuArrowType.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### RefHookedGimmick


<!-- auto-summary:fields:RefHookedGimmick -->

> **Summary.** Reference to the ref hooked gimmick object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAGimmickBase* RefHookedGimmick;
```

Connected types: [AMIAGimmickBase](MIAGimmickBase.md).

### RefRopeTopArrow


<!-- auto-summary:fields:RefRopeTopArrow -->

> **Summary.** Reference to the ref rope top arrow object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UArrowComponent* RefRopeTopArrow;
```

### RefRopeBottomArrow


<!-- auto-summary:fields:RefRopeBottomArrow -->

> **Summary.** Reference to the ref rope bottom arrow object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UArrowComponent* RefRopeBottomArrow;
```

### RefApproachTopArrow


<!-- auto-summary:fields:RefApproachTopArrow -->

> **Summary.** Reference to the ref approach top arrow object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UArrowComponent* RefApproachTopArrow;
```

### RefHookPointArrow


<!-- auto-summary:fields:RefHookPointArrow -->

> **Summary.** Reference to the ref hook point arrow object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UArrowComponent* RefHookPointArrow;
```

### RefClimbWallComponent


<!-- auto-summary:fields:RefClimbWallComponent -->

> **Summary.** Reference to the ref climb wall component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAClimbWallComponent* RefClimbWallComponent;
```

Connected types: [UMIAClimbWallComponent](MIAClimbWallComponent.md).

### OnStartMantleUpDelegate


<!-- auto-summary:fields:OnStartMantleUpDelegate -->

> **Summary.** Callback invoked when start mantle up delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIARopeClimbVoidDelegate OnStartMantleUpDelegate;
```

Connected types: [FMIARopeClimbVoidDelegate](MIARopeClimbVoidDelegateDelegate.md).

### OnReachedBottomDelegate


<!-- auto-summary:fields:OnReachedBottomDelegate -->

> **Summary.** Callback invoked when reached bottom delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIARopeClimbVoidDelegate OnReachedBottomDelegate;
```

Connected types: [FMIARopeClimbVoidDelegate](MIARopeClimbVoidDelegateDelegate.md).

### OnLeftBottomDelegate


<!-- auto-summary:fields:OnLeftBottomDelegate -->

> **Summary.** Callback invoked when left bottom delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIARopeClimbVoidDelegate OnLeftBottomDelegate;
```

Connected types: [FMIARopeClimbVoidDelegate](MIARopeClimbVoidDelegateDelegate.md).

### InAirRotSpeed


<!-- auto-summary:fields:InAirRotSpeed -->

> **Summary.** Rate or multiplier for in air rot speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float InAirRotSpeed;
```

### ForceScaleA


<!-- auto-summary:fields:ForceScaleA -->

> **Summary.** Numeric value for force scale a.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ForceScaleA;
```

### ForceScaleB


<!-- auto-summary:fields:ForceScaleB -->

> **Summary.** Numeric value for force scale b.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ForceScaleB;
```

### ForceScaleC


<!-- auto-summary:fields:ForceScaleC -->

> **Summary.** Numeric value for force scale c.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ForceScaleC;
```

### bRegRopeMode


<!-- auto-summary:fields:bRegRopeMode -->

> **Summary.** Boolean flag for reg rope mode.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bRegRopeMode;
```

### HarnessMesh


<!-- auto-summary:fields:HarnessMesh -->

> **Summary.** Reference to the harness mesh object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USkeletalMeshComponent* HarnessMesh;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGA_Player_RegRopeBase](MIAGA_Player_RegRopeBase.md) | inherits | parent / interface |
