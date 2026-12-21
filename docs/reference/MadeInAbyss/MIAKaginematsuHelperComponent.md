# UMIAKaginematsuHelperComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 65 · C++ access: `protected` · callable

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

Header line 69 · C++ access: `protected` · reflection only; not declared Blueprint callable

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

Header line 73 · C++ access: `public` · callable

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

Header line 76 · C++ access: `public` · callable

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

Header line 79 · C++ access: `public` · callable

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

Header line 82 · C++ access: `public` · callable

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

Header line 85 · C++ access: `public` · callable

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

Header line 88 · C++ access: `public` · callable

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

Header line 91 · C++ access: `public` · callable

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

Header line 94 · C++ access: `public` · callable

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

Header line 97 · C++ access: `public` · callable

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

Header line 100 · C++ access: `public` · callable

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

Header line 103 · C++ access: `public` · callable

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

Header line 21 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText HelpText_Set;
```

### HelpText_ClimbDown

Header line 24 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText HelpText_ClimbDown;
```

### HelpText_ClimbUp

Header line 27 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText HelpText_ClimbUp;
```

### HelpText_Remove

Header line 30 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText HelpText_Remove;
```

### HelpText_Catch

Header line 33 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText HelpText_Catch;
```

### bIgnoreBottomApproach

Header line 36 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIgnoreBottomApproach;
```

### MeasureGroundDistanceCompletedDelegate

Header line 39 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FKaginematsuMeasureDistDelegate MeasureGroundDistanceCompletedDelegate;
```

Connected types: [FKaginematsuMeasureDistDelegate](KaginematsuMeasureDistDelegateDelegate.md).

### RefDummyRope

Header line 43 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
UMIACableComponent* RefDummyRope;
```

Connected types: [UMIACableComponent](MIACableComponent.md).

### RefSetOnDummyRope

Header line 46 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
UMIACableComponent* RefSetOnDummyRope;
```

Connected types: [UMIACableComponent](MIACableComponent.md).

### RefSetOnRopeMesh

Header line 49 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
USkeletalMeshComponent* RefSetOnRopeMesh;
```

### RefHookRopeMesh

Header line 52 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
UStaticMeshComponent* RefHookRopeMesh;
```

### RefHookPointArrow

Header line 55 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
UArrowComponent* RefHookPointArrow;
```

### SocketNames

Header line 58 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
TArray<FName> SocketNames;
```
