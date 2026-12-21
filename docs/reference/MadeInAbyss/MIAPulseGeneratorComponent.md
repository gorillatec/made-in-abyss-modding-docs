# UMIAPulseGeneratorComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Adds pulse generator behavior to its owning actor; extends actor component.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAPulseGeneratorComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAPulseGeneratorComponent : public UActorComponent
```

## Inheritance and interfaces

- `UActorComponent` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [GetMixAmplitude](#fn-getmixamplitude) | pure |
| [GetAmplitude](#fn-getamplitude) | pure |

<a id="fn-getmixamplitude"></a>
### GetMixAmplitude


<!-- auto-summary:methods:GetMixAmplitude -->

> **Summary.** Returns mix amplitude.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetMixAmplitude(const int32 Index1, const int32 Index2);
```

**Target:** a live `UMIAPulseGeneratorComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index1` | Input | `const int32` | — |
| `Index2` | Input | `const int32` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getamplitude"></a>
### GetAmplitude


<!-- auto-summary:methods:GetAmplitude -->

> **Summary.** Returns amplitude.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetAmplitude(const int32 Index);
```

**Target:** a live `UMIAPulseGeneratorComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Generators


<!-- auto-summary:fields:Generators -->

> **Summary.** Collection of generators values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAGeneratorSetting> Generators;
```

Connected types: [FMIAGeneratorSetting](MIAGeneratorSetting.md).
