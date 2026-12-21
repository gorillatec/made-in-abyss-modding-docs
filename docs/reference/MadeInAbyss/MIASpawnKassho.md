# AMIASpawnKassho

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASpawnKassho">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIASpawnKassho : public AMIASpawnSimple
```

## Inheritance and interfaces

- [AMIASpawnSimple](MIASpawnSimple.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SpawnKassho](#fn-spawnkassho) | callable |
| [RemovePlayerDelegates](#fn-removeplayerdelegates) | callable |
| [OnUpdateVisual](#fn-onupdatevisual) | Blueprint implementation event; callable |
| [OnStateStart](#fn-onstatestart) | callable |
| [OnStateEnd](#fn-onstateend) | callable |
| [OnEndPlayerOverlap](#fn-onendplayeroverlap) | callable |
| [OnDamaged](#fn-ondamaged) | Blueprint implementation event; callable |
| [OnCoverBraek](#fn-oncoverbraek) | Blueprint implementation event; callable |
| [OnBulletHit](#fn-onbullethit) | callable |
| [OnBeginPlayerOverlap](#fn-onbeginplayeroverlap) | callable |
| [OnAttacked](#fn-onattacked) | callable |
| [GetLifeRate](#fn-getliferate) | pure |
| [CalcDamage](#fn-calcdamage) | callable |
| [AddPlayerDelegates](#fn-addplayerdelegates) | callable |

<a id="fn-spawnkassho"></a>
### SpawnKassho

Header line 41 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SpawnKassho();
```

**Target:** a live `AMIASpawnKassho` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-removeplayerdelegates"></a>
### RemovePlayerDelegates

Header line 45 · C++ access: `protected` · callable

```cpp
UFUNCTION(BlueprintCallable)
void RemovePlayerDelegates();
```

**Target:** a live `AMIASpawnKassho` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onupdatevisual"></a>
### OnUpdateVisual

Header line 49 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnUpdateVisual();
```

**Target:** a live `AMIASpawnKassho` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onstatestart"></a>
### OnStateStart

Header line 52 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnStateStart(FGameplayTagContainer inTags, FGameplayTagContainer inAddedTags);
```

**Target:** a live `AMIASpawnKassho` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `inTags` | Input | `FGameplayTagContainer` | — |
| `inAddedTags` | Input | `FGameplayTagContainer` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onstateend"></a>
### OnStateEnd

Header line 55 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnStateEnd(FGameplayTagContainer inTags, FGameplayTagContainer inRemovedTags);
```

**Target:** a live `AMIASpawnKassho` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `inTags` | Input | `FGameplayTagContainer` | — |
| `inRemovedTags` | Input | `FGameplayTagContainer` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onendplayeroverlap"></a>
### OnEndPlayerOverlap

Header line 59 · C++ access: `private` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnEndPlayerOverlap(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex);
```

**Target:** a live `AMIASpawnKassho` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OverlappedComponent` | Input | `UPrimitiveComponent*` | — |
| `OtherActor` | Input | `AActor*` | — |
| `OtherComp` | Input | `UPrimitiveComponent*` | — |
| `OtherBodyIndex` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ondamaged"></a>
### OnDamaged

Header line 63 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnDamaged();
```

**Target:** a live `AMIASpawnKassho` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-oncoverbraek"></a>
### OnCoverBraek

Header line 66 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnCoverBraek();
```

**Target:** a live `AMIASpawnKassho` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onbullethit"></a>
### OnBulletHit

Header line 70 · C++ access: `private` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnBulletHit(UPrimitiveComponent* HitComp, AActor* OtherActor, UPrimitiveComponent* OtherComp, FVector NormalImpulse, const FHitResult& Hit);
```

**Target:** a live `AMIASpawnKassho` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `HitComp` | Input | `UPrimitiveComponent*` | — |
| `OtherActor` | Input | `AActor*` | — |
| `OtherComp` | Input | `UPrimitiveComponent*` | — |
| `NormalImpulse` | Input | `FVector` | — |
| `Hit` | Input | `const FHitResult&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onbeginplayeroverlap"></a>
### OnBeginPlayerOverlap

Header line 73 · C++ access: `private` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnBeginPlayerOverlap(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex, bool bFromSweep, const FHitResult& SweepResult);
```

**Target:** a live `AMIASpawnKassho` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OverlappedComponent` | Input | `UPrimitiveComponent*` | — |
| `OtherActor` | Input | `AActor*` | — |
| `OtherComp` | Input | `UPrimitiveComponent*` | — |
| `OtherBodyIndex` | Input | `int32` | — |
| `bFromSweep` | Input | `bool` | — |
| `SweepResult` | Input | `const FHitResult&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onattacked"></a>
### OnAttacked

Header line 77 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnAttacked();
```

**Target:** a live `AMIASpawnKassho` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getliferate"></a>
### GetLifeRate

Header line 80 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetLifeRate();
```

**Target:** a live `AMIASpawnKassho` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-calcdamage"></a>
### CalcDamage

Header line 83 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void CalcDamage(float damageAmount);
```

**Target:** a live `AMIASpawnKassho` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `damageAmount` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addplayerdelegates"></a>
### AddPlayerDelegates

Header line 87 · C++ access: `protected` · callable

```cpp
UFUNCTION(BlueprintCallable)
void AddPlayerDelegates();
```

**Target:** a live `AMIASpawnKassho` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### bRidingOnCap

Header line 18 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bRidingOnCap;
```

### bIsBreaked

Header line 21 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsBreaked;
```

### bIsSpawned

Header line 24 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsSpawned;
```

### MaxLife

Header line 27 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MaxLife;
```

### Life

Header line 30 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Life;
```

### OverlapCollision

Header line 33 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USphereComponent* OverlapCollision;
```

### BulletCheckCollision

Header line 36 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UStaticMeshComponent* BulletCheckCollision;
```
