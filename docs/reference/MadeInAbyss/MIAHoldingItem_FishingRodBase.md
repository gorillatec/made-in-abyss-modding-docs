# AMIAHoldingItem_FishingRodBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared holding item fishing rod behavior and data; extends holding item base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAHoldingItem_FishingRodBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAHoldingItem_FishingRodBase : public AMIAHoldingItemBase, public IMIAHoldingItem_FishingRodInterface
```

## Inheritance and interfaces

- [AMIAHoldingItemBase](MIAHoldingItemBase.md)
- [IMIAHoldingItem_FishingRodInterface](MIAHoldingItem_FishingRodInterface.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnEntryWaterSurface](#fn-onentrywatersurface) | callable |
| [OnClosedRingMenu](#fn-onclosedringmenu) | callable |
| [Enabled](#fn-enabled) | callable |
| [Disabled](#fn-disabled) | callable |

<a id="fn-onentrywatersurface"></a>
### OnEntryWaterSurface


<!-- auto-summary:methods:OnEntryWaterSurface -->

> **Summary.** Handles the entry water surface event.

```cpp
UFUNCTION(BlueprintCallable)
void OnEntryWaterSurface(const FVector& EntryPoint, const FRotator& surfaceRot);
```

**Target:** a live `AMIAHoldingItem_FishingRodBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `EntryPoint` | Input | `const FVector&` | — |
| `surfaceRot` | Input | `const FRotator&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onclosedringmenu"></a>
### OnClosedRingMenu


<!-- auto-summary:methods:OnClosedRingMenu -->

> **Summary.** Handles the closed ring menu event.

```cpp
UFUNCTION(BlueprintCallable)
void OnClosedRingMenu();
```

**Target:** a live `AMIAHoldingItem_FishingRodBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-enabled"></a>
### Enabled


<!-- auto-summary:methods:Enabled -->

> **Summary.** Enables d behavior.

```cpp
UFUNCTION(BlueprintCallable)
void Enabled(bool bEnable);
```

**Target:** a live `AMIAHoldingItem_FishingRodBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bEnable` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-disabled"></a>
### Disabled


<!-- auto-summary:methods:Disabled -->

> **Summary.** Disables d behavior.

```cpp
UFUNCTION(BlueprintCallable)
void Disabled(bool bDisable);
```

**Target:** a live `AMIAHoldingItem_FishingRodBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bDisable` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### FishingLineTopHand


<!-- auto-summary:fields:FishingLineTopHand -->

> **Summary.** Reference to the fishing line top hand object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIACableComponent* FishingLineTopHand;
```

Connected types: [UMIACableComponent](MIACableComponent.md).

### FishingLineHandFloat


<!-- auto-summary:fields:FishingLineHandFloat -->

> **Summary.** Reference to the fishing line hand float object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIACableComponent* FishingLineHandFloat;
```

Connected types: [UMIACableComponent](MIACableComponent.md).

### FishingLineFloatHook


<!-- auto-summary:fields:FishingLineFloatHook -->

> **Summary.** Reference to the fishing line float hook object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIACableComponent* FishingLineFloatHook;
```

Connected types: [UMIACableComponent](MIACableComponent.md).

### FishingLineTopFloat


<!-- auto-summary:fields:FishingLineTopFloat -->

> **Summary.** Reference to the fishing line top float object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIACableComponent* FishingLineTopFloat;
```

Connected types: [UMIACableComponent](MIACableComponent.md).

### FishingLineForPiranha


<!-- auto-summary:fields:FishingLineForPiranha -->

> **Summary.** Reference to the fishing line for piranha object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIACableComponent* FishingLineForPiranha;
```

Connected types: [UMIACableComponent](MIACableComponent.md).

### FishingLineForPiranhaFloat


<!-- auto-summary:fields:FishingLineForPiranhaFloat -->

> **Summary.** Reference to the fishing line for piranha float object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIACableComponent* FishingLineForPiranhaFloat;
```

Connected types: [UMIACableComponent](MIACableComponent.md).

### FloatActorClass


<!-- auto-summary:fields:FloatActorClass -->

> **Summary.** Stored float actor class value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<AActor> FloatActorClass;
```

### HookActorClass


<!-- auto-summary:fields:HookActorClass -->

> **Summary.** Stored hook actor class value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<AActor> HookActorClass;
```

### HookedFishActorClass


<!-- auto-summary:fields:HookedFishActorClass -->

> **Summary.** Stored hooked fish actor class value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<AActor> HookedFishActorClass;
```

### FloatActor


<!-- auto-summary:fields:FloatActor -->

> **Summary.** Reference to the float actor object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAFishingFloatBase* FloatActor;
```

Connected types: [AMIAFishingFloatBase](MIAFishingFloatBase.md).

### OnPulledHookSuccessDelegate


<!-- auto-summary:fields:OnPulledHookSuccessDelegate -->

> **Summary.** Callback invoked when pulled hook success delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAFishingRodVoidDelegate OnPulledHookSuccessDelegate;
```

Connected types: [FMIAFishingRodVoidDelegate](MIAFishingRodVoidDelegateDelegate.md).

### OnPulledHookFailDelegate


<!-- auto-summary:fields:OnPulledHookFailDelegate -->

> **Summary.** Callback invoked when pulled hook fail delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAFishingRodVoidDelegate OnPulledHookFailDelegate;
```

Connected types: [FMIAFishingRodVoidDelegate](MIAFishingRodVoidDelegateDelegate.md).

### HookActor


<!-- auto-summary:fields:HookActor -->

> **Summary.** Reference to the hook actor object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AActor* HookActor;
```

### HookedFishActor


<!-- auto-summary:fields:HookedFishActor -->

> **Summary.** Reference to the hooked fish actor object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AActor* HookedFishActor;
```

### TmpHookedAIFishActor


<!-- auto-summary:fields:TmpHookedAIFishActor -->

> **Summary.** Reference to the tmp hooked artificial intelligence fish actor object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AActor* TmpHookedAIFishActor;
```

### RefSpawner


<!-- auto-summary:fields:RefSpawner -->

> **Summary.** Reference to the ref spawner object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TWeakObjectPtr<AMIAFishSpawn> RefSpawner;
```

Connected types: [AMIAFishSpawn](MIAFishSpawn.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGA_Player_FishingBase](MIAGA_Player_FishingBase.md) | property | `RefFishingRod` |
