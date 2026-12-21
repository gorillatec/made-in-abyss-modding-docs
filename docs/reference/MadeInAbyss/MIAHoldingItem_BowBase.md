# AMIAHoldingItem_BowBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAHoldingItem_BowBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAHoldingItem_BowBase : public AMIAHoldingItem_RangedWeaponBase, public IMIAHoldingItem_BowInterface
```

## Inheritance and interfaces

- [AMIAHoldingItem_RangedWeaponBase](MIAHoldingItem_RangedWeaponBase.md)
- [IMIAHoldingItem_BowInterface](MIAHoldingItem_BowInterface.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnClosedRingMenu](#fn-onclosedringmenu) | callable |
| [CreateFitArrow](#fn-createfitarrow) | callable |

<a id="fn-onclosedringmenu"></a>
### OnClosedRingMenu

Header line 39 · C++ access: `private` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnClosedRingMenu();
```

**Target:** a live `AMIAHoldingItem_BowBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-createfitarrow"></a>
### CreateFitArrow

Header line 43 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void CreateFitArrow(int32 ArrowItemId);
```

**Target:** a live `AMIAHoldingItem_BowBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ArrowItemId` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### IdleToAimMontage

Header line 15 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* IdleToAimMontage;
```

### ShotMontage

Header line 18 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* ShotMontage;
```

### AimIdleMontage

Header line 21 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* AimIdleMontage;
```

### AimOffsetShotMontage

Header line 24 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* AimOffsetShotMontage;
```

### FitArrowMeshes

Header line 27 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<int32, UStaticMesh*> FitArrowMeshes;
```

### FitArrowComponent

Header line 30 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UStaticMeshComponent* FitArrowComponent;
```

### HandAttachedArrowComponent

Header line 33 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UStaticMeshComponent* HandAttachedArrowComponent;
```
