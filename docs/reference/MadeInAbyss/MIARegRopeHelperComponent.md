# UMIARegRopeHelperComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Adds reg rope helper behavior to its owning actor; extends actor component.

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


<!-- auto-summary:methods:StartRegRope -->

> **Summary.** Starts reg rope behavior.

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


<!-- auto-summary:methods:EndRegRope -->

> **Summary.** Performs end reg rope using supplied game state.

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


<!-- auto-summary:fields:LoadObject -->

> **Summary.** Reference to the load object object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSoftObjectPtr<UMIARegRopeSet> LoadObject;
```

Connected types: [UMIARegRopeSet](MIARegRopeSet.md).

### ArmMeshOffsetLoc


<!-- auto-summary:fields:ArmMeshOffsetLoc -->

> **Summary.** Vector value for arm mesh offset loc.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector ArmMeshOffsetLoc;
```

### ArmMeshOffsetRot


<!-- auto-summary:fields:ArmMeshOffsetRot -->

> **Summary.** Rotation value for arm mesh offset rot.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator ArmMeshOffsetRot;
```

### WireOffsetLoc


<!-- auto-summary:fields:WireOffsetLoc -->

> **Summary.** Vector value for wire offset loc.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector WireOffsetLoc;
```

### WireWidth


<!-- auto-summary:fields:WireWidth -->

> **Summary.** Spatial limit or size for wire width.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float WireWidth;
```

### WireNumSides


<!-- auto-summary:fields:WireNumSides -->

> **Summary.** Numeric value for wire num sides.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 WireNumSides;
```

### WireSolverIterations


<!-- auto-summary:fields:WireSolverIterations -->

> **Summary.** Numeric value for wire solver iterations.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 WireSolverIterations;
```

### ArmSetOffsetLoc


<!-- auto-summary:fields:ArmSetOffsetLoc -->

> **Summary.** Vector value for arm set offset loc.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector ArmSetOffsetLoc;
```

### ArmSetOffsetRot


<!-- auto-summary:fields:ArmSetOffsetRot -->

> **Summary.** Rotation value for arm set offset rot.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator ArmSetOffsetRot;
```

### PerWireMaterialLength


<!-- auto-summary:fields:PerWireMaterialLength -->

> **Summary.** Number or size of per wire material length.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float PerWireMaterialLength;
```

### InteractingGimmick


<!-- auto-summary:fields:InteractingGimmick -->

> **Summary.** Reference to the interacting gimmick object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
TWeakObjectPtr<AActor> InteractingGimmick;
```

### LoadedRegRopeSet


<!-- auto-summary:fields:LoadedRegRopeSet -->

> **Summary.** Reference to the loaded reg rope set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
UMIARegRopeSet* LoadedRegRopeSet;
```

Connected types: [UMIARegRopeSet](MIARegRopeSet.md).

### SpawnedArmMesh


<!-- auto-summary:fields:SpawnedArmMesh -->

> **Summary.** Reference to the spawned arm mesh object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
USkeletalMeshComponent* SpawnedArmMesh;
```

### SpawnedWire


<!-- auto-summary:fields:SpawnedWire -->

> **Summary.** Reference to the spawned wire object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
UMIACableComponent* SpawnedWire;
```

Connected types: [UMIACableComponent](MIACableComponent.md).

### BackupBlendSpace


<!-- auto-summary:fields:BackupBlendSpace -->

> **Summary.** Reference to the backup blend space object or class.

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
