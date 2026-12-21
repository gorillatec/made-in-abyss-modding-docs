# UMIARegRopeHelperComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIARegRopeHelperComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIARegRopeHelperComponent : public UActorComponent
```

## Inheritance and interfaces

- `UActorComponent` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [StartRegRope](#fn-startregrope) | callable |
| [EndRegRope](#fn-endregrope) | callable |

<a id="fn-startregrope"></a>
### StartRegRope

Header line 67 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void StartRegRope(AActor* Gimmick);
```

**Target:** a live `UMIARegRopeHelperComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Gimmick` | Input | `AActor*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-endregrope"></a>
### EndRegRope

Header line 70 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void EndRegRope();
```

**Target:** a live `UMIARegRopeHelperComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### LoadObject

Header line 18 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSoftObjectPtr<UMIARegRopeSet> LoadObject;
```

Connected types: [UMIARegRopeSet](MIARegRopeSet.md).

### ArmMeshOffsetLoc

Header line 21 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector ArmMeshOffsetLoc;
```

### ArmMeshOffsetRot

Header line 24 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator ArmMeshOffsetRot;
```

### WireOffsetLoc

Header line 27 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector WireOffsetLoc;
```

### WireWidth

Header line 30 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float WireWidth;
```

### WireNumSides

Header line 33 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 WireNumSides;
```

### WireSolverIterations

Header line 36 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 WireSolverIterations;
```

### ArmSetOffsetLoc

Header line 39 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector ArmSetOffsetLoc;
```

### ArmSetOffsetRot

Header line 42 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator ArmSetOffsetRot;
```

### PerWireMaterialLength

Header line 45 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float PerWireMaterialLength;
```

### InteractingGimmick

Header line 48 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
TWeakObjectPtr<AActor> InteractingGimmick;
```

### LoadedRegRopeSet

Header line 52 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
UMIARegRopeSet* LoadedRegRopeSet;
```

Connected types: [UMIARegRopeSet](MIARegRopeSet.md).

### SpawnedArmMesh

Header line 55 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
USkeletalMeshComponent* SpawnedArmMesh;
```

### SpawnedWire

Header line 58 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
UMIACableComponent* SpawnedWire;
```

Connected types: [UMIACableComponent](MIACableComponent.md).

### BackupBlendSpace

Header line 61 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
UBlendSpaceBase* BackupBlendSpace;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGA_Player_RegRopeActionBase](MIAGA_Player_RegRopeActionBase.md) | property | `RefRegRopeHelper` |
| [UMIAGA_Player_RegRopeBase](MIAGA_Player_RegRopeBase.md) | property | `RefRegRopeHelper` |
| [UMIAGA_RegRopeBase](MIAGA_RegRopeBase.md) | property | `RefHelper` |
| [UMIAGA_RegRope_ActionBase](MIAGA_RegRope_ActionBase.md) | property | `RefHelper` |
