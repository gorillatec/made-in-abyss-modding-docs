# UMIAChangeMapHelperComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAChangeMapHelperComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAChangeMapHelperComponent : public UMIAGimmickHelperComponent
```

## Inheritance and interfaces

- [UMIAGimmickHelperComponent](MIAGimmickHelperComponent.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [MoveDecided](#fn-movedecided) | callable |
| [CheckEnteredCollision](#fn-checkenteredcollision) | callable |

<a id="fn-movedecided"></a>
### MoveDecided

Header line 47 · C++ access: `protected` · callable

```cpp
UFUNCTION(BlueprintCallable)
void MoveDecided();
```

**Target:** a live `UMIAChangeMapHelperComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-checkenteredcollision"></a>
### CheckEnteredCollision

Header line 50 · C++ access: `protected` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool CheckEnteredCollision(AActor* OtherActor, UPrimitiveComponent* OtherComp);
```

**Target:** a live `UMIAChangeMapHelperComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OtherActor` | Input | `AActor*` | — |
| `OtherComp` | Input | `UPrimitiveComponent*` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### HelpText_NextMap

Header line 14 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText HelpText_NextMap;
```

### HelpText_MoveInMap

Header line 17 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText HelpText_MoveInMap;
```

### GotoMapNo

Header line 20 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 GotoMapNo;
```

### GoToMapPoint

Header line 23 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 GoToMapPoint;
```

### bUseMapName

Header line 26 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bUseMapName;
```

### NextMapNo

Header line 29 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 NextMapNo;
```

### NextMapPoint

Header line 32 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 NextMapPoint;
```

### bIsDecided

Header line 35 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsDecided;
```

### bIsTravel

Header line 38 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsTravel;
```

### MapChangeCost

Header line 41 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAMapChangeCost MapChangeCost;
```

Connected types: [FMIAMapChangeCost](MIAMapChangeCost.md).
