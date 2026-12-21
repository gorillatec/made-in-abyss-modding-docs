# UMIAAbnormalInfomation

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores abnormal infomation information used by game systems; extends data asset.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAAbnormalInfomation">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAAbnormalInfomation : public UDataAsset
```

## Inheritance and interfaces

- `UDataAsset` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [Import](#fn-import) | callable |

<a id="fn-import"></a>
### Import


<!-- auto-summary:methods:Import -->

> **Summary.** Performs import using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void Import();
```

**Target:** a live `UMIAAbnormalInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Settings


<!-- auto-summary:fields:Settings -->

> **Summary.** Collection of settings values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAAbnormalSetting> Settings;
```

Connected types: [FMIAAbnormalSetting](MIAAbnormalSetting.md).

### EnemySettings


<!-- auto-summary:fields:EnemySettings -->

> **Summary.** Collection of enemy settings values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAAbnormalSetting> EnemySettings;
```

Connected types: [FMIAAbnormalSetting](MIAAbnormalSetting.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAAbnormalState](MIAAbnormalState.md) | property | `AbnormalInfo` |
