# AMIAPhantomManager

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Coordinates phantom objects and lifecycle; extends actor.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAPhantomManager">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAPhantomManager : public AActor
```

## Inheritance and interfaces

- `AActor` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SpawnPhantom](#fn-spawnphantom) | callable |
| [OnSpawnPhantom](#fn-onspawnphantom) | Blueprint implementation event; callable |
| [GetSpawnLocationAndRotation](#fn-getspawnlocationandrotation) | callable |
| [DestroyPhantom](#fn-destroyphantom) | callable |
| [AddSpawnedPhantom](#fn-addspawnedphantom) | callable |

<a id="fn-spawnphantom"></a>
### SpawnPhantom


<!-- auto-summary:methods:SpawnPhantom -->

> **Summary.** One random group per activation.

```cpp
UFUNCTION(BlueprintCallable)
void SpawnPhantom();
```

**Target:** a live `AMIAPhantomManager` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onspawnphantom"></a>
### OnSpawnPhantom


<!-- auto-summary:methods:OnSpawnPhantom -->

> **Summary.** Handles the spawn phantom event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnSpawnPhantom(const TSoftClassPtr<AMIAPhantomActor>& Asset);
```

**Target:** a live `AMIAPhantomManager` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Asset` | Input | `const TSoftClassPtr<AMIAPhantomActor>&` | [AMIAPhantomActor](MIAPhantomActor.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getspawnlocationandrotation"></a>
### GetSpawnLocationAndRotation


<!-- auto-summary:methods:GetSpawnLocationAndRotation -->

> **Summary.** Samples a single radial candidate.

```cpp
UFUNCTION(BlueprintCallable)
bool GetSpawnLocationAndRotation(FVector& Location, FRotator& Rotation);
```

**Target:** a live `AMIAPhantomManager` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Location` | Output reference | `FVector&` | — |
| `Rotation` | Output reference | `FRotator&` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-destroyphantom"></a>
### DestroyPhantom


<!-- auto-summary:methods:DestroyPhantom -->

> **Summary.** Requests retirement for every tracked phantom and clears the active-group latch.

```cpp
UFUNCTION(BlueprintCallable)
void DestroyPhantom();
```

**Target:** a live `AMIAPhantomManager` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addspawnedphantom"></a>
### AddSpawnedPhantom


<!-- auto-summary:methods:AddSpawnedPhantom -->

> **Summary.** Adds spawned phantom.

```cpp
UFUNCTION(BlueprintCallable)
void AddSpawnedPhantom(AMIAPhantomActor* Actor);
```

**Target:** a live `AMIAPhantomManager` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Actor` | Input | `AMIAPhantomActor*` | [AMIAPhantomActor](MIAPhantomActor.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### MembersList


<!-- auto-summary:fields:MembersList -->

> **Summary.** Collection of members list values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FPhantomMembers> MembersList;
```

Connected types: [FPhantomMembers](PhantomMembers.md).

### FadeOutDistance


<!-- auto-summary:fields:FadeOutDistance -->

> **Summary.** Spatial limit or size for fade out distance.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float FadeOutDistance;
```

### FadeInDistance


<!-- auto-summary:fields:FadeInDistance -->

> **Summary.** Spatial limit or size for fade in distance.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float FadeInDistance;
```

### RelocationDistance


<!-- auto-summary:fields:RelocationDistance -->

> **Summary.** Spatial limit or size for relocation distance.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RelocationDistance;
```

### VoicePlaybackIntervalMin


<!-- auto-summary:fields:VoicePlaybackIntervalMin -->

> **Summary.** Numeric value for voice playback interval min.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float VoicePlaybackIntervalMin;
```

### VoicePlaybackIntervalMax


<!-- auto-summary:fields:VoicePlaybackIntervalMax -->

> **Summary.** Numeric value for voice playback interval max.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float VoicePlaybackIntervalMax;
```

### SpawnedList


<!-- auto-summary:fields:SpawnedList -->

> **Summary.** Collection of spawned list values.

```cpp
UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<TWeakObjectPtr<AMIAPhantomActor>> SpawnedList;
```

Connected types: [AMIAPhantomActor](MIAPhantomActor.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGameInstance](MIAGameInstance.md) | property | `PhantomManager` |
