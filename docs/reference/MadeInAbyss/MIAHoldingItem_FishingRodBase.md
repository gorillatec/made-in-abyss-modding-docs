# AMIAHoldingItem_FishingRodBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 73 · C++ access: `protected` · callable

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

Header line 77 · C++ access: `private` · callable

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

Header line 81 · C++ access: `public` · callable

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

Header line 84 · C++ access: `public` · callable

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

Header line 20 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIACableComponent* FishingLineTopHand;
```

Connected types: [UMIACableComponent](MIACableComponent.md).

### FishingLineHandFloat

Header line 23 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIACableComponent* FishingLineHandFloat;
```

Connected types: [UMIACableComponent](MIACableComponent.md).

### FishingLineFloatHook

Header line 26 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIACableComponent* FishingLineFloatHook;
```

Connected types: [UMIACableComponent](MIACableComponent.md).

### FishingLineTopFloat

Header line 29 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIACableComponent* FishingLineTopFloat;
```

Connected types: [UMIACableComponent](MIACableComponent.md).

### FishingLineForPiranha

Header line 32 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIACableComponent* FishingLineForPiranha;
```

Connected types: [UMIACableComponent](MIACableComponent.md).

### FishingLineForPiranhaFloat

Header line 35 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIACableComponent* FishingLineForPiranhaFloat;
```

Connected types: [UMIACableComponent](MIACableComponent.md).

### FloatActorClass

Header line 38 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<AActor> FloatActorClass;
```

### HookActorClass

Header line 41 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<AActor> HookActorClass;
```

### HookedFishActorClass

Header line 44 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<AActor> HookedFishActorClass;
```

### FloatActor

Header line 47 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAFishingFloatBase* FloatActor;
```

Connected types: [AMIAFishingFloatBase](MIAFishingFloatBase.md).

### OnPulledHookSuccessDelegate

Header line 50 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAFishingRodVoidDelegate OnPulledHookSuccessDelegate;
```

Connected types: [FMIAFishingRodVoidDelegate](MIAFishingRodVoidDelegateDelegate.md).

### OnPulledHookFailDelegate

Header line 53 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAFishingRodVoidDelegate OnPulledHookFailDelegate;
```

Connected types: [FMIAFishingRodVoidDelegate](MIAFishingRodVoidDelegateDelegate.md).

### HookActor

Header line 57 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AActor* HookActor;
```

### HookedFishActor

Header line 60 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AActor* HookedFishActor;
```

### TmpHookedAIFishActor

Header line 63 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AActor* TmpHookedAIFishActor;
```

### RefSpawner

Header line 66 · C++ `protected` · read/write in Blueprint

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
