# FMIAModularCharaInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups modular chara information fields including additional parts, appearance into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAModularCharaInfo">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIAModularCharaInfo : public FTableRowBase
```

## Inheritance and interfaces

- `FTableRowBase` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### ID


<!-- auto-summary:fields:ID -->

> **Summary.** Identifier for the associated record.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ID;
```

### Appearance


<!-- auto-summary:fields:Appearance -->

> **Summary.** Stored appearance value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterAppearance Appearance;
```

Connected types: [FMIACharacterAppearance](MIACharacterAppearance.md).

### Costume


<!-- auto-summary:fields:Costume -->

> **Summary.** Stored costume value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAEquipCostume Costume;
```

Connected types: [FMIAEquipCostume](MIAEquipCostume.md).

### AdditionalParts


<!-- auto-summary:fields:AdditionalParts -->

> **Summary.** Collection of additional parts values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<int32> AdditionalParts;
```

### CapsuleHalf


<!-- auto-summary:fields:CapsuleHalf -->

> **Summary.** Numeric value for capsule half.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CapsuleHalf;
```

### IdleBlendSpace


<!-- auto-summary:fields:IdleBlendSpace -->

> **Summary.** Reference to the idle blend space object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSoftObjectPtr<UBlendSpaceBase> IdleBlendSpace;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | returns | [GetMIAModularCharaInfo](MIADatabaseFunctionLibrary.md#fn-getmiamodularcharainfo) |
