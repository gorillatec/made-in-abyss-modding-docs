# FMIASeekerPartsMeshInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups seeker parts mesh information fields including condition bits, mesh into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASeekerPartsMeshInfo">Open this type in the interactive class reference</a>

```cpp
struct FMIASeekerPartsMeshInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Mesh


<!-- auto-summary:fields:Mesh -->

> **Summary.** Reference to the mesh object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
USkeletalMesh* Mesh;
```

### Type


<!-- auto-summary:fields:Type -->

> **Summary.** Category or mode used for type.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMIASeekerPartsMeshType Type;
```

Connected types: [EMIASeekerPartsMeshType](EMIASeekerPartsMeshType.md).

### ConditionBits


<!-- auto-summary:fields:ConditionBits -->

> **Summary.** Numeric value for condition bits.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ConditionBits;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIASeekerPartsMeshInfoSet](MIASeekerPartsMeshInfoSet.md) | property | `Infos` |
