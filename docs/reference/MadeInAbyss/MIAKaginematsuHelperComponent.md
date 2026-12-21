# UMIAKaginematsuHelperComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Adds kaginematsu helper behavior to its owning actor; extends gimmick helper component.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAKaginematsuHelperComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAKaginematsuHelperComponent : public UMIAGimmickHelperComponent
```

## Inheritance and interfaces

- [UMIAGimmickHelperComponent](MIAGimmickHelperComponent.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnStateEndOfPlayer](#fn-onstateendofplayer) | callable |
| [OnSetOnEnd](#fn-onsetonend) | reflection only; not declared Blueprint callable |
| [CheckEnteredTop](#fn-checkenteredtop) | callable |
| [CheckEnteredCollisionForCatch](#fn-checkenteredcollisionforcatch) | callable |
| [CheckEnteredBottom](#fn-checkenteredbottom) | callable |
| [BP_ShowDummyRope](#fn-bp_showdummyrope) | callable |
| [BP_RequestMeasureGroundDistance](#fn-bp_requestmeasuregrounddistance) | callable |
| [BP_OnReachedTop](#fn-bp_onreachedtop) | callable |
| [BP_OnReachedBottom](#fn-bp_onreachedbottom) | callable |
| [BP_OnLeftTop](#fn-bp_onlefttop) | callable |
| [BP_OnLeftBottom](#fn-bp_onleftbottom) | callable |
| [BP_InitDummyRope](#fn-bp_initdummyrope) | callable |
| [BP_HideDummyRope](#fn-bp_hidedummyrope) | callable |

<a id="fn-onstateendofplayer"></a>
### OnStateEndOfPlayer


<!-- auto-summary:methods:OnStateEndOfPlayer -->

> **Summary.** The only operations free the two by-value tag containers.

```cpp
UFUNCTION(BlueprintCallable)
void OnStateEndOfPlayer(FGameplayTagContainer Tags, FGameplayTagContainer removedTags);
```

**Target:** a live `UMIAKaginematsuHelperComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tags` | Input | `FGameplayTagContainer` | — |
| `removedTags` | Input | `FGameplayTagContainer` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onsetonend"></a>
### OnSetOnEnd


<!-- auto-summary:methods:OnSetOnEnd -->

> **Summary.** Clears tick reason bit 0.

```cpp
UFUNCTION()
void OnSetOnEnd(FName NotifyName, const FBranchingPointNotifyPayload& BranchingPointNotifyPayload);
```

**Target:** a live `UMIAKaginematsuHelperComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `NotifyName` | Input | `FName` | — |
| `BranchingPointNotifyPayload` | Input | `const FBranchingPointNotifyPayload&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-checkenteredtop"></a>
### CheckEnteredTop


<!-- auto-summary:methods:CheckEnteredTop -->

> **Summary.** Checks vine, Reg and installed-rope alternatives.

```cpp
UFUNCTION(BlueprintCallable)
bool CheckEnteredTop(AActor* OtherActor, UPrimitiveComponent* OtherComp);
```

**Target:** a live `UMIAKaginematsuHelperComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OtherActor` | Input | `AActor*` | — |
| `OtherComp` | Input | `UPrimitiveComponent*` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-checkenteredcollisionforcatch"></a>
### CheckEnteredCollisionForCatch


<!-- auto-summary:methods:CheckEnteredCollisionForCatch -->

> **Summary.** An airborne catch requires an installed rope or vine and excludes fatal falls.

```cpp
UFUNCTION(BlueprintCallable)
bool CheckEnteredCollisionForCatch(AActor* OtherActor, UPrimitiveComponent* OtherComp);
```

**Target:** a live `UMIAKaginematsuHelperComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OtherActor` | Input | `AActor*` | — |
| `OtherComp` | Input | `UPrimitiveComponent*` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-checkenteredbottom"></a>
### CheckEnteredBottom


<!-- auto-summary:methods:CheckEnteredBottom -->

> **Summary.** Rejects disabled, airborne and jumping approaches.

```cpp
UFUNCTION(BlueprintCallable)
bool CheckEnteredBottom(AActor* OtherActor, UPrimitiveComponent* OtherComp);
```

**Target:** a live `UMIAKaginematsuHelperComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OtherActor` | Input | `AActor*` | — |
| `OtherComp` | Input | `UPrimitiveComponent*` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_showdummyrope"></a>
### BP_ShowDummyRope


<!-- auto-summary:methods:BP_ShowDummyRope -->

> **Summary.** Handles Blueprint show dummy rope.

```cpp
UFUNCTION(BlueprintCallable)
void BP_ShowDummyRope(UAnimMontage* MontageToPlay, bool bNewSetup);
```

**Target:** a live `UMIAKaginematsuHelperComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MontageToPlay` | Input | `UAnimMontage*` | — |
| `bNewSetup` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_requestmeasuregrounddistance"></a>
### BP_RequestMeasureGroundDistance


<!-- auto-summary:methods:BP_RequestMeasureGroundDistance -->

> **Summary.** Handles Blueprint request measure ground distance.

```cpp
UFUNCTION(BlueprintCallable)
void BP_RequestMeasureGroundDistance(UArrowComponent* ropeTopArrow, float groundCheckDist);
```

**Target:** a live `UMIAKaginematsuHelperComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ropeTopArrow` | Input | `UArrowComponent*` | — |
| `groundCheckDist` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onreachedtop"></a>
### BP_OnReachedTop


<!-- auto-summary:methods:BP_OnReachedTop -->

> **Summary.** Handles Blueprint on reached top.

```cpp
UFUNCTION(BlueprintCallable)
void BP_OnReachedTop(AActor* OtherActor, UPrimitiveComponent* OtherComp);
```

**Target:** a live `UMIAKaginematsuHelperComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OtherActor` | Input | `AActor*` | — |
| `OtherComp` | Input | `UPrimitiveComponent*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onreachedbottom"></a>
### BP_OnReachedBottom


<!-- auto-summary:methods:BP_OnReachedBottom -->

> **Summary.** Handles Blueprint on reached bottom.

```cpp
UFUNCTION(BlueprintCallable)
void BP_OnReachedBottom(AActor* OtherActor, UPrimitiveComponent* OtherComp);
```

**Target:** a live `UMIAKaginematsuHelperComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OtherActor` | Input | `AActor*` | — |
| `OtherComp` | Input | `UPrimitiveComponent*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onlefttop"></a>
### BP_OnLeftTop


<!-- auto-summary:methods:BP_OnLeftTop -->

> **Summary.** Handles Blueprint on left top.

```cpp
UFUNCTION(BlueprintCallable)
void BP_OnLeftTop(AActor* OtherActor, UPrimitiveComponent* OtherComp);
```

**Target:** a live `UMIAKaginematsuHelperComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OtherActor` | Input | `AActor*` | — |
| `OtherComp` | Input | `UPrimitiveComponent*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onleftbottom"></a>
### BP_OnLeftBottom


<!-- auto-summary:methods:BP_OnLeftBottom -->

> **Summary.** Handles Blueprint on left bottom.

```cpp
UFUNCTION(BlueprintCallable)
void BP_OnLeftBottom(AActor* OtherActor, UPrimitiveComponent* OtherComp);
```

**Target:** a live `UMIAKaginematsuHelperComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OtherActor` | Input | `AActor*` | — |
| `OtherComp` | Input | `UPrimitiveComponent*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_initdummyrope"></a>
### BP_InitDummyRope


<!-- auto-summary:methods:BP_InitDummyRope -->

> **Summary.** Handles Blueprint init dummy rope.

```cpp
UFUNCTION(BlueprintCallable)
void BP_InitDummyRope(UMIACableComponent* dummyRope, UMIACableComponent* setOnDummyRope, USkeletalMeshComponent* setOnRopeMesh, UStaticMeshComponent* hookRopeMesh, UArrowComponent* hookPointArrow, float ropeLength);
```

**Target:** a live `UMIAKaginematsuHelperComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `dummyRope` | Input | `UMIACableComponent*` | [UMIACableComponent](MIACableComponent.md) |
| `setOnDummyRope` | Input | `UMIACableComponent*` | [UMIACableComponent](MIACableComponent.md) |
| `setOnRopeMesh` | Input | `USkeletalMeshComponent*` | — |
| `hookRopeMesh` | Input | `UStaticMeshComponent*` | — |
| `hookPointArrow` | Input | `UArrowComponent*` | — |
| `ropeLength` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_hidedummyrope"></a>
### BP_HideDummyRope


<!-- auto-summary:methods:BP_HideDummyRope -->

> **Summary.** Handles Blueprint hide dummy rope.

```cpp
UFUNCTION(BlueprintCallable)
void BP_HideDummyRope();
```

**Target:** a live `UMIAKaginematsuHelperComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### HelpText_Set


<!-- auto-summary:fields:HelpText_Set -->

> **Summary.** Text used for help text set.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText HelpText_Set;
```

### HelpText_ClimbDown


<!-- auto-summary:fields:HelpText_ClimbDown -->

> **Summary.** Text used for help text climb down.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText HelpText_ClimbDown;
```

### HelpText_ClimbUp


<!-- auto-summary:fields:HelpText_ClimbUp -->

> **Summary.** Text used for help text climb up.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText HelpText_ClimbUp;
```

### HelpText_Remove


<!-- auto-summary:fields:HelpText_Remove -->

> **Summary.** Text used for help text remove.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText HelpText_Remove;
```

### HelpText_Catch


<!-- auto-summary:fields:HelpText_Catch -->

> **Summary.** Text used for help text catch.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText HelpText_Catch;
```

### bIgnoreBottomApproach


<!-- auto-summary:fields:bIgnoreBottomApproach -->

> **Summary.** Boolean flag for ignore bottom approach.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIgnoreBottomApproach;
```

### MeasureGroundDistanceCompletedDelegate


<!-- auto-summary:fields:MeasureGroundDistanceCompletedDelegate -->

> **Summary.** Callback for measure ground distance completed delegate.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FKaginematsuMeasureDistDelegate MeasureGroundDistanceCompletedDelegate;
```

Connected types: [FKaginematsuMeasureDistDelegate](KaginematsuMeasureDistDelegateDelegate.md).

### RefDummyRope


<!-- auto-summary:fields:RefDummyRope -->

> **Summary.** Reference to the ref dummy rope object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
UMIACableComponent* RefDummyRope;
```

Connected types: [UMIACableComponent](MIACableComponent.md).

### RefSetOnDummyRope


<!-- auto-summary:fields:RefSetOnDummyRope -->

> **Summary.** Reference to the ref set on dummy rope object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
UMIACableComponent* RefSetOnDummyRope;
```

Connected types: [UMIACableComponent](MIACableComponent.md).

### RefSetOnRopeMesh


<!-- auto-summary:fields:RefSetOnRopeMesh -->

> **Summary.** Reference to the ref set on rope mesh object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
USkeletalMeshComponent* RefSetOnRopeMesh;
```

### RefHookRopeMesh


<!-- auto-summary:fields:RefHookRopeMesh -->

> **Summary.** Reference to the ref hook rope mesh object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
UStaticMeshComponent* RefHookRopeMesh;
```

### RefHookPointArrow


<!-- auto-summary:fields:RefHookPointArrow -->

> **Summary.** Reference to the ref hook point arrow object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
UArrowComponent* RefHookPointArrow;
```

### SocketNames


<!-- auto-summary:fields:SocketNames -->

> **Summary.** Collection of socket names values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
TArray<FName> SocketNames;
```
