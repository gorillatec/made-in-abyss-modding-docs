# AMIAPhantomManager

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 38 · C++ access: `public` · callable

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

Header line 41 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 44 · C++ access: `public` · callable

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

Header line 47 · C++ access: `public` · callable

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

Header line 50 · C++ access: `public` · callable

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

Header line 15 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FPhantomMembers> MembersList;
```

Connected types: [FPhantomMembers](PhantomMembers.md).

### FadeOutDistance

Header line 18 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float FadeOutDistance;
```

### FadeInDistance

Header line 21 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float FadeInDistance;
```

### RelocationDistance

Header line 24 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RelocationDistance;
```

### VoicePlaybackIntervalMin

Header line 27 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float VoicePlaybackIntervalMin;
```

### VoicePlaybackIntervalMax

Header line 30 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float VoicePlaybackIntervalMax;
```

### SpawnedList

Header line 33 · C++ `public` · no Blueprint read/write flag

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
