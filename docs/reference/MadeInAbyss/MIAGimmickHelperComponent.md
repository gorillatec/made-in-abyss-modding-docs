# UMIAGimmickHelperComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Adds gimmick helper behavior to its owning actor; extends actor component.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGimmickHelperComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGimmickHelperComponent : public UActorComponent
```

## Inheritance and interfaces

- `UActorComponent` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnStateStart](#fn-onstatestart) | callable |
| [OnStateEnd](#fn-onstateend) | callable |
| [OnClosedOptionMenu](#fn-onclosedoptionmenu) | callable |
| [BP_SetActionHelp](#fn-bp_setactionhelp) | callable |
| [BP_OnPlayerStateStart](#fn-bp_onplayerstatestart) | callable |
| [BP_OnPlayerStateEnd](#fn-bp_onplayerstateend) | callable |
| [BP_OnLeftCollision](#fn-bp_onleftcollision) | callable |
| [BP_OnEnteredCollision](#fn-bp_onenteredcollision) | callable |
| [BP_IsInteractableNow](#fn-bp_isinteractablenow) | callable |
| [BP_Interact](#fn-bp_interact) | callable |

<a id="fn-onstatestart"></a>
### OnStateStart


<!-- auto-summary:methods:OnStateStart -->

> **Summary.** Rechecks live player-zero state, independently of the supplied tag deltas.

```cpp
UFUNCTION(BlueprintCallable)
void OnStateStart(FGameplayTagContainer inTags, FGameplayTagContainer inAddedTags);
```

**Target:** a live `UMIAGimmickHelperComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `inTags` | Input | `FGameplayTagContainer` | — |
| `inAddedTags` | Input | `FGameplayTagContainer` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onstateend"></a>
### OnStateEnd


<!-- auto-summary:methods:OnStateEnd -->

> **Summary.** Rechecks live player-zero state, independently of the supplied tag deltas.

```cpp
UFUNCTION(BlueprintCallable)
void OnStateEnd(FGameplayTagContainer inTags, FGameplayTagContainer inRemovedTags);
```

**Target:** a live `UMIAGimmickHelperComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `inTags` | Input | `FGameplayTagContainer` | — |
| `inRemovedTags` | Input | `FGameplayTagContainer` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onclosedoptionmenu"></a>
### OnClosedOptionMenu


<!-- auto-summary:methods:OnClosedOptionMenu -->

> **Summary.** Rechecks live player-zero state, independently of the supplied tag deltas.

```cpp
UFUNCTION(BlueprintCallable)
void OnClosedOptionMenu();
```

**Target:** a live `UMIAGimmickHelperComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_setactionhelp"></a>
### BP_SetActionHelp


<!-- auto-summary:methods:BP_SetActionHelp -->

> **Summary.** Handles Blueprint set action help.

```cpp
UFUNCTION(BlueprintCallable)
void BP_SetActionHelp(EMIAGimmickActionHelpType helpType, UPrimitiveComponent* actionHelp, FVector2D renderOffset, bool bAttachPlayer, float attachPlayerOffsetHeight);
```

**Target:** a live `UMIAGimmickHelperComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `helpType` | Input | `EMIAGimmickActionHelpType` | [EMIAGimmickActionHelpType](EMIAGimmickActionHelpType.md) |
| `actionHelp` | Input | `UPrimitiveComponent*` | — |
| `renderOffset` | Input | `FVector2D` | — |
| `bAttachPlayer` | Input | `bool` | — |
| `attachPlayerOffsetHeight` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onplayerstatestart"></a>
### BP_OnPlayerStateStart


<!-- auto-summary:methods:BP_OnPlayerStateStart -->

> **Summary.** Handles Blueprint on player state start.

```cpp
UFUNCTION(BlueprintCallable)
void BP_OnPlayerStateStart(const FGameplayTag& Tag);
```

**Target:** a live `UMIAGimmickHelperComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tag` | Input | `const FGameplayTag&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onplayerstateend"></a>
### BP_OnPlayerStateEnd


<!-- auto-summary:methods:BP_OnPlayerStateEnd -->

> **Summary.** Handles Blueprint on player state end.

```cpp
UFUNCTION(BlueprintCallable)
void BP_OnPlayerStateEnd(const FGameplayTag& Tag, bool bInterrupted);
```

**Target:** a live `UMIAGimmickHelperComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tag` | Input | `const FGameplayTag&` | — |
| `bInterrupted` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onleftcollision"></a>
### BP_OnLeftCollision


<!-- auto-summary:methods:BP_OnLeftCollision -->

> **Summary.** Tracks collisions, uses the owner interaction interface and guards recursive Blueprint callbacks.

```cpp
UFUNCTION(BlueprintCallable)
bool BP_OnLeftCollision(AActor* OtherActor, UPrimitiveComponent* OtherComp, uint8 SlotNo);
```

**Target:** a live `UMIAGimmickHelperComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OtherActor` | Input | `AActor*` | — |
| `OtherComp` | Input | `UPrimitiveComponent*` | — |
| `SlotNo` | Input | `uint8` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onenteredcollision"></a>
### BP_OnEnteredCollision


<!-- auto-summary:methods:BP_OnEnteredCollision -->

> **Summary.** Tracks collisions, uses the owner interaction interface and guards recursive Blueprint callbacks.

```cpp
UFUNCTION(BlueprintCallable)
bool BP_OnEnteredCollision(AActor* OtherActor, UPrimitiveComponent* OtherComp, uint8 SlotNo);
```

**Target:** a live `UMIAGimmickHelperComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OtherActor` | Input | `AActor*` | — |
| `OtherComp` | Input | `UPrimitiveComponent*` | — |
| `SlotNo` | Input | `uint8` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_isinteractablenow"></a>
### BP_IsInteractableNow


<!-- auto-summary:methods:BP_IsInteractableNow -->

> **Summary.** Tracks collisions, uses the owner interaction interface and guards recursive Blueprint callbacks.

```cpp
UFUNCTION(BlueprintCallable)
bool BP_IsInteractableNow(AActor* Actor, EGimmickInput inInput);
```

**Target:** a live `UMIAGimmickHelperComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Actor` | Input | `AActor*` | — |
| `inInput` | Input | `EGimmickInput` | [EGimmickInput](EGimmickInput.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_interact"></a>
### BP_Interact


<!-- auto-summary:methods:BP_Interact -->

> **Summary.** Tracks collisions, uses the owner interaction interface and guards recursive Blueprint callbacks.

```cpp
UFUNCTION(BlueprintCallable)
bool BP_Interact(AActor* Actor, EGimmickInput gimmickInput);
```

**Target:** a live `UMIAGimmickHelperComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Actor` | Input | `AActor*` | — |
| `gimmickInput` | Input | `EGimmickInput` | [EGimmickInput](EGimmickInput.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### RefChara


<!-- auto-summary:fields:RefChara -->

> **Summary.** Reference to the ref chara object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
ACharacter* RefChara;
```

### bDisableActionHelpCheck


<!-- auto-summary:fields:bDisableActionHelpCheck -->

> **Summary.** Boolean flag for disable action help check.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bDisableActionHelpCheck;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAChangeMapHelperComponent](MIAChangeMapHelperComponent.md) | inherits | parent / interface |
| [UMIAFishingPointHelperComponent](MIAFishingPointHelperComponent.md) | inherits | parent / interface |
| [UMIAHakenHelperComponent](MIAHakenHelperComponent.md) | inherits | parent / interface |
| [UMIAKaginematsuHelperComponent](MIAKaginematsuHelperComponent.md) | inherits | parent / interface |
