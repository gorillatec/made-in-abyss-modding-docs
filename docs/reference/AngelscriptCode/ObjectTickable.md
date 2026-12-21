# UObjectTickable

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · AngelscriptCode** · Source header

<!-- auto-summary:class -->

> **Summary.** World-aware object helper with a Blueprint tick callback.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FAngelscriptCode.ObjectTickable">Open this type in the interactive class reference</a>

```cpp
class ANGELSCRIPTCODE_API UObjectTickable : public UObject
```

## Inheritance and interfaces

- `UObject` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetWorldContext](#fn-setworldcontext) | callable; world context |
| [SetWorld](#fn-setworld) | callable |
| [DestroyObject](#fn-destroyobject) | callable |
| [BP_Tick](#fn-bp_tick) | Blueprint implementation event; callable |

<a id="fn-setworldcontext"></a>
### SetWorldContext


<!-- auto-summary:methods:SetWorldContext -->

> **Summary.** Resolves and stores a world from another object.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
void SetWorldContext(UObject* WorldContext);
```

**Target:** a live `UObjectTickable` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContext` | Input | `UObject*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setworld"></a>
### SetWorld


<!-- auto-summary:methods:SetWorld -->

> **Summary.** Associates the tickable with a specific world.

```cpp
UFUNCTION(BlueprintCallable)
void SetWorld(UWorld* InWorld);
```

**Target:** a live `UObjectTickable` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InWorld` | Input | `UWorld*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-destroyobject"></a>
### DestroyObject


<!-- auto-summary:methods:DestroyObject -->

> **Summary.** Destroys this helper object.

```cpp
UFUNCTION(BlueprintCallable)
void DestroyObject();
```

**Target:** a live `UObjectTickable` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_tick"></a>
### BP_Tick


<!-- auto-summary:methods:BP_Tick -->

> **Summary.** Calls the Blueprint tick hook with elapsed seconds.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_Tick(float deltaTime);
```

**Target:** a live `UObjectTickable` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### World


<!-- auto-summary:fields:World -->

> **Summary.** World that drives this object’s scripted tick.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UWorld* World;
```
