# UMIACliffStaggerBackComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIACliffStaggerBackComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIACliffStaggerBackComponent : public UActorComponent
```

## Inheritance and interfaces

- `UActorComponent` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [CheckFloor](#fn-checkfloor) | pure |

<a id="fn-checkfloor"></a>
### CheckFloor

Header line 65 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool CheckFloor() const;
```

**Target:** a live `UMIACliffStaggerBackComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### bCliffEdge

Header line 16 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bCliffEdge;
```

### bEnableStaggerBack

Header line 19 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bEnableStaggerBack;
```

### OnEnterCliffEdgeDelegate

Header line 22 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACliffStaggerBackEnterCliffEdgeDelegate OnEnterCliffEdgeDelegate;
```

Connected types: [FMIACliffStaggerBackEnterCliffEdgeDelegate](MIACliffStaggerBackEnterCliffEdgeDelegateDelegate.md).

### OnLeaveCliffEdgeDelegate

Header line 25 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACliffStaggerBackVoidDelegate OnLeaveCliffEdgeDelegate;
```

Connected types: [FMIACliffStaggerBackVoidDelegate](MIACliffStaggerBackVoidDelegateDelegate.md).

### DetectCliffEdge_ForwardLength1

Header line 28 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DetectCliffEdge_ForwardLength1;
```

### DetectCliffEdge_ForwardLength2

Header line 31 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DetectCliffEdge_ForwardLength2;
```

### DetectCliffEdge_DownwardLength

Header line 34 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DetectCliffEdge_DownwardLength;
```

### ForwardMove_ForwardLength

Header line 37 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ForwardMove_ForwardLength;
```

### ForwardMove_Radius

Header line 40 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ForwardMove_Radius;
```

### DetectWall_ForwardLength

Header line 43 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DetectWall_ForwardLength;
```

### DetectWall_DownwardLength

Header line 46 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DetectWall_DownwardLength;
```

### DetectWall_Radius

Header line 49 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DetectWall_Radius;
```

### ForwardVectorUsedForCheck

Header line 52 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector ForwardVectorUsedForCheck;
```

### RotationUsedForCheck

Header line 55 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator RotationUsedForCheck;
```

### RefClimbWallComponent

Header line 59 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAClimbWallComponent* RefClimbWallComponent;
```

Connected types: [UMIAClimbWallComponent](MIAClimbWallComponent.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerBase](MIAPlayerBase.md) | property | `CliffStaggerBackComponent` |
| [UMIAGA_Player_CliffStaggerBack](MIAGA_Player_CliffStaggerBack.md) | property | `RefCliffStaggerBackComponent` |
| [UMIAGA_Player_LookingDownCliff](MIAGA_Player_LookingDownCliff.md) | property | `RefCliffStaggerBackComponent` |
