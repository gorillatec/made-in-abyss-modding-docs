# UMIAPlayerAbyssCursingMontageInfoSet

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for player abyss cursing montage info.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAPlayerAbyssCursingMontageInfoSet">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAPlayerAbyssCursingMontageInfoSet : public UDataAsset
```

## Inheritance and interfaces

- `UDataAsset` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [AutoFillMontageLength](#fn-autofillmontagelength) | callable |

<a id="fn-autofillmontagelength"></a>
### AutoFillMontageLength


<!-- auto-summary:methods:AutoFillMontageLength -->

> **Summary.** Performs auto fill montage length using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void AutoFillMontageLength();
```

**Target:** a live `UMIAPlayerAbyssCursingMontageInfoSet` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Infos


<!-- auto-summary:fields:Infos -->

> **Summary.** Lookup table for infos.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<FGameplayTag, FMIAPlayerAbyssCursingMontageInfo> Infos;
```

Connected types: [FMIAPlayerAbyssCursingMontageInfo](MIAPlayerAbyssCursingMontageInfo.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerBase](MIAPlayerBase.md) | property | `AbyssCursingMontageInfoSet` |
| [UMIACompositeSettingInfoSet](MIACompositeSettingInfoSet.md) | property | `AbyssCursingMontageInfoSet` |
