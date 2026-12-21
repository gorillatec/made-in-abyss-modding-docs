# UObjectInWorld

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · AngelscriptCode** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FAngelscriptCode.ObjectInWorld">Open this type in the interactive class reference</a>

```cpp
class ANGELSCRIPTCODE_API UObjectInWorld : public UObject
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

<a id="fn-setworldcontext"></a>
### SetWorldContext

Header line 17 · C++ access: `public` · callable; world context

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
void SetWorldContext(UObject* WorldContext);
```

**Target:** a live `UObjectInWorld` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContext` | Input | `UObject*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setworld"></a>
### SetWorld

Header line 20 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetWorld(UWorld* InWorld);
```

**Target:** a live `UObjectInWorld` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InWorld` | Input | `UWorld*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-destroyobject"></a>
### DestroyObject

Header line 23 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void DestroyObject();
```

**Target:** a live `UObjectInWorld` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### World

Header line 12 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UWorld* World;
```
