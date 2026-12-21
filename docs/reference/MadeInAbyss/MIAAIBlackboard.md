# AMIAAIBlackboard

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines artificial intelligence blackboard gameplay or editor data and behavior; extends artificial intelligence controller.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAAIBlackboard">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAAIBlackboard : public AAIController
```

## Inheritance and interfaces

- `AAIController` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetBlackboardValueAsVector](#fn-setblackboardvalueasvector) | callable |
| [SetBlackboardValueAsInt](#fn-setblackboardvalueasint) | callable |
| [SetBlackboardValueAsFloat](#fn-setblackboardvalueasfloat) | callable |
| [SetBlackboardValueAsBool](#fn-setblackboardvalueasbool) | callable |
| [SetBlackboardValueAsActor](#fn-setblackboardvalueasactor) | callable |
| [GetBlackboardValueAsVectorEx](#fn-getblackboardvalueasvectorex) | pure |
| [GetBlackboardValueAsVector](#fn-getblackboardvalueasvector) | pure |
| [GetBlackboardValueAsInt](#fn-getblackboardvalueasint) | pure |
| [GetBlackboardValueAsFloat](#fn-getblackboardvalueasfloat) | pure |
| [GetBlackboardValueAsBool](#fn-getblackboardvalueasbool) | pure |
| [GetBlackboardValueAsActor](#fn-getblackboardvalueasactor) | pure |

<a id="fn-setblackboardvalueasvector"></a>
### SetBlackboardValueAsVector


<!-- auto-summary:methods:SetBlackboardValueAsVector -->

> **Summary.** Sets blackboard value as vector.

```cpp
UFUNCTION(BlueprintCallable)
void SetBlackboardValueAsVector(const FName& KeyName, FVector Value);
```

**Target:** a live `AMIAAIBlackboard` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `KeyName` | Input | `const FName&` | — |
| `Value` | Input | `FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setblackboardvalueasint"></a>
### SetBlackboardValueAsInt


<!-- auto-summary:methods:SetBlackboardValueAsInt -->

> **Summary.** Sets blackboard value as int.

```cpp
UFUNCTION(BlueprintCallable)
void SetBlackboardValueAsInt(const FName& KeyName, int32 Value);
```

**Target:** a live `AMIAAIBlackboard` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `KeyName` | Input | `const FName&` | — |
| `Value` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setblackboardvalueasfloat"></a>
### SetBlackboardValueAsFloat


<!-- auto-summary:methods:SetBlackboardValueAsFloat -->

> **Summary.** Sets blackboard value as float.

```cpp
UFUNCTION(BlueprintCallable)
void SetBlackboardValueAsFloat(const FName& KeyName, float Value);
```

**Target:** a live `AMIAAIBlackboard` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `KeyName` | Input | `const FName&` | — |
| `Value` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setblackboardvalueasbool"></a>
### SetBlackboardValueAsBool


<!-- auto-summary:methods:SetBlackboardValueAsBool -->

> **Summary.** Sets blackboard value as bool.

```cpp
UFUNCTION(BlueprintCallable)
void SetBlackboardValueAsBool(const FName& KeyName, bool Value);
```

**Target:** a live `AMIAAIBlackboard` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `KeyName` | Input | `const FName&` | — |
| `Value` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setblackboardvalueasactor"></a>
### SetBlackboardValueAsActor


<!-- auto-summary:methods:SetBlackboardValueAsActor -->

> **Summary.** Sets blackboard value as actor.

```cpp
UFUNCTION(BlueprintCallable)
void SetBlackboardValueAsActor(const FName& KeyName, AActor* Value);
```

**Target:** a live `AMIAAIBlackboard` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `KeyName` | Input | `const FName&` | — |
| `Value` | Input | `AActor*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getblackboardvalueasvectorex"></a>
### GetBlackboardValueAsVectorEx


<!-- auto-summary:methods:GetBlackboardValueAsVectorEx -->

> **Summary.** Returns blackboard value as vector ex.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FVector GetBlackboardValueAsVectorEx(const FBlackboardKeySelector& InTargetKey) const;
```

**Target:** a live `AMIAAIBlackboard` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InTargetKey` | Input | `const FBlackboardKeySelector&` | — |
| Return value | Output | `FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getblackboardvalueasvector"></a>
### GetBlackboardValueAsVector


<!-- auto-summary:methods:GetBlackboardValueAsVector -->

> **Summary.** Returns blackboard value as vector data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FVector GetBlackboardValueAsVector(const FName& KeyName);
```

**Target:** a live `AMIAAIBlackboard` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `KeyName` | Input | `const FName&` | — |
| Return value | Output | `FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getblackboardvalueasint"></a>
### GetBlackboardValueAsInt


<!-- auto-summary:methods:GetBlackboardValueAsInt -->

> **Summary.** Reads an integer value from the blackboard using the supplied key name.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetBlackboardValueAsInt(const FName& KeyName) const;
```

**Target:** a live `AMIAAIBlackboard` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `KeyName` | Input | `const FName&` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getblackboardvalueasfloat"></a>
### GetBlackboardValueAsFloat


<!-- auto-summary:methods:GetBlackboardValueAsFloat -->

> **Summary.** Returns blackboard value as float data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetBlackboardValueAsFloat(const FName& KeyName) const;
```

**Target:** a live `AMIAAIBlackboard` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `KeyName` | Input | `const FName&` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getblackboardvalueasbool"></a>
### GetBlackboardValueAsBool


<!-- auto-summary:methods:GetBlackboardValueAsBool -->

> **Summary.** Returns blackboard value as bool data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool GetBlackboardValueAsBool(const FName& KeyName) const;
```

**Target:** a live `AMIAAIBlackboard` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `KeyName` | Input | `const FName&` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getblackboardvalueasactor"></a>
### GetBlackboardValueAsActor


<!-- auto-summary:methods:GetBlackboardValueAsActor -->

> **Summary.** The wrapper has no distinct matched call.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
AActor* GetBlackboardValueAsActor(const FName& KeyName) const;
```

**Target:** a live `AMIAAIBlackboard` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `KeyName` | Input | `const FName&` | — |
| Return value | Output | `AActor*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### BlackboardComponent


<!-- auto-summary:fields:BlackboardComponent -->

> **Summary.** Reference to the blackboard component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UBlackboardComponent* BlackboardComponent;
```

### BehaviorTreeComponent


<!-- auto-summary:fields:BehaviorTreeComponent -->

> **Summary.** Reference to the behavior tree component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UBehaviorTreeComponent* BehaviorTreeComponent;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAAIControllerBase](MIAAIControllerBase.md) | inherits | parent / interface |
| [AMIAFishControllerBase](MIAFishControllerBase.md) | inherits | parent / interface |
