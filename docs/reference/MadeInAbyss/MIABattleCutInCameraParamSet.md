# UMIABattleCutInCameraParamSet

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for battle cut in camera param.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIABattleCutInCameraParamSet">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIABattleCutInCameraParamSet : public UDataAsset, public IMIADataAssetInterface
```

## Inheritance and interfaces

- `UDataAsset` (engine/external)
- [IMIADataAssetInterface](MIADataAssetInterface.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [ExecAutoGenerate](#fn-execautogenerate) | callable |

<a id="fn-execautogenerate"></a>
### ExecAutoGenerate


<!-- auto-summary:methods:ExecAutoGenerate -->

> **Summary.** Performs exec auto generate using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void ExecAutoGenerate();
```

**Target:** a live `UMIABattleCutInCameraParamSet` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Params


<!-- auto-summary:fields:Params -->

> **Summary.** Lookup table for params.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<FString, FMIABattleCutInCameraParam> Params;
```

Connected types: [FMIABattleCutInCameraParam](MIABattleCutInCameraParam.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerBase](MIAPlayerBase.md) | property | `BattleCutInCameraParamSet` |
