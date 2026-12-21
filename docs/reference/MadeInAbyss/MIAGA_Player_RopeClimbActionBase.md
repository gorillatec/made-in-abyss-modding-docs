# UMIAGA_Player_RopeClimbActionBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_RopeClimbActionBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_RopeClimbActionBase : public UMIAGA_PlayerBase
```

## Inheritance and interfaces

- [UMIAGA_PlayerBase](MIAGA_PlayerBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnPlayMontageFailed](#fn-onplaymontagefailed) | callable |
| [OnPlayMontageCompleted](#fn-onplaymontagecompleted) | callable |
| [OnMoveToFinished](#fn-onmovetofinished) | callable |
| [OnMoveToFailed](#fn-onmovetofailed) | callable |
| [OnMoveToAlmostArrived](#fn-onmovetoalmostarrived) | callable |

<a id="fn-onplaymontagefailed"></a>
### OnPlayMontageFailed

Header line 49 · C++ access: `private` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnPlayMontageFailed();
```

**Target:** a live `UMIAGA_Player_RopeClimbActionBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onplaymontagecompleted"></a>
### OnPlayMontageCompleted

Header line 52 · C++ access: `private` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnPlayMontageCompleted();
```

**Target:** a live `UMIAGA_Player_RopeClimbActionBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onmovetofinished"></a>
### OnMoveToFinished

Header line 55 · C++ access: `private` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnMoveToFinished();
```

**Target:** a live `UMIAGA_Player_RopeClimbActionBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onmovetofailed"></a>
### OnMoveToFailed

Header line 58 · C++ access: `private` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnMoveToFailed();
```

**Target:** a live `UMIAGA_Player_RopeClimbActionBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onmovetoalmostarrived"></a>
### OnMoveToAlmostArrived

Header line 61 · C++ access: `private` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnMoveToAlmostArrived();
```

**Target:** a live `UMIAGA_Player_RopeClimbActionBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### bUseAnimPlayRate

Header line 17 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bUseAnimPlayRate;
```

### bNeedMoveTo

Header line 20 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bNeedMoveTo;
```

### bMoveToRotationOnly

Header line 23 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bMoveToRotationOnly;
```

### bAllowAlmostArrived

Header line 26 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bAllowAlmostArrived;
```

### ApproachLocArrowType

Header line 29 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMIAKaginematsuArrowType ApproachLocArrowType;
```

Connected types: [EMIAKaginematsuArrowType](EMIAKaginematsuArrowType.md).

### RopeMontageType

Header line 32 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMIAPlayerRopeMontageType RopeMontageType;
```

Connected types: [EMIAPlayerRopeMontageType](EMIAPlayerRopeMontageType.md).

### NextGAClass

Header line 35 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> NextGAClass;
```

### RefGimmick

Header line 39 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
AActor* RefGimmick;
```

### PlayMontage

Header line 42 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
UAnimMontage* PlayMontage;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGA_Player_RopeClimb_EndBottom](MIAGA_Player_RopeClimb_EndBottom.md) | inherits | parent / interface |
| [UMIAGA_Player_RopeClimb_EndTop](MIAGA_Player_RopeClimb_EndTop.md) | inherits | parent / interface |
| [UMIAGA_Player_RopeClimb_RopeSet](MIAGA_Player_RopeClimb_RopeSet.md) | inherits | parent / interface |
| [UMIAGA_Player_RopeClimb_StartBottom](MIAGA_Player_RopeClimb_StartBottom.md) | inherits | parent / interface |
| [UMIAGA_Player_RopeClimb_StartCatch](MIAGA_Player_RopeClimb_StartCatch.md) | inherits | parent / interface |
| [UMIAGA_Player_RopeClimb_StartTop](MIAGA_Player_RopeClimb_StartTop.md) | inherits | parent / interface |
