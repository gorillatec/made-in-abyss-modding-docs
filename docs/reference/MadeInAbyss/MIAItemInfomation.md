# FMIAItemInfomation

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups item infomation fields including abnormal state, accessory slot into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAItemInfomation">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIAItemInfomation : public FTableRowBase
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

### SortId


<!-- auto-summary:fields:SortId -->

> **Summary.** Identifier for sort.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 SortId;
```

### Index


<!-- auto-summary:fields:Index -->

> **Summary.** Position of the selected entry in its collection.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Index;
```

### Name


<!-- auto-summary:fields:Name -->

> **Summary.** Text used for name.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText Name;
```

### Gid


<!-- auto-summary:fields:Gid -->

> **Summary.** Numeric value for gid.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Gid;
```

### IconId


<!-- auto-summary:fields:IconId -->

> **Summary.** Identifier for icon.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 IconId;
```

### Kind


<!-- auto-summary:fields:Kind -->

> **Summary.** Category or mode used for kind.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EItemKind Kind;
```

Connected types: [EItemKind](EItemKind.md).

### Kind2


<!-- auto-summary:fields:Kind2 -->

> **Summary.** Category or mode used for kind2.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EItemKind Kind2;
```

Connected types: [EItemKind](EItemKind.md).

### Grade


<!-- auto-summary:fields:Grade -->

> **Summary.** Numeric value for grade.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Grade;
```

### Offensive


<!-- auto-summary:fields:Offensive -->

> **Summary.** Numeric value for offensive.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Offensive;
```

### AbnormalState


<!-- auto-summary:fields:AbnormalState -->

> **Summary.** Category or mode used for abnormal state.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMonsAbnormalState AbnormalState;
```

Connected types: [EMonsAbnormalState](EMonsAbnormalState.md).

### OccurAbnormal


<!-- auto-summary:fields:OccurAbnormal -->

> **Summary.** Numeric value for occur abnormal.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float OccurAbnormal;
```

### Defensive


<!-- auto-summary:fields:Defensive -->

> **Summary.** Numeric value for defensive.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Defensive;
```

### OccurCritical


<!-- auto-summary:fields:OccurCritical -->

> **Summary.** Numeric value for occur critical.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float OccurCritical;
```

### MaxHave


<!-- auto-summary:fields:MaxHave -->

> **Summary.** Numeric value for max have.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 MaxHave;
```

### Weight


<!-- auto-summary:fields:Weight -->

> **Summary.** Numeric value for weight.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Weight;
```

### Retailers


<!-- auto-summary:fields:Retailers -->

> **Summary.** Category or mode used for retailers.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
ERetailersKind Retailers;
```

Connected types: [ERetailersKind](ERetailersKind.md).

### Price


<!-- auto-summary:fields:Price -->

> **Summary.** Numeric value for price.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Price;
```

### ReleaseCondition


<!-- auto-summary:fields:ReleaseCondition -->

> **Summary.** Numeric value for release condition.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ReleaseCondition;
```

### GeneralValue


<!-- auto-summary:fields:GeneralValue -->

> **Summary.** Numeric value for general value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float GeneralValue;
```

### HelpId


<!-- auto-summary:fields:HelpId -->

> **Summary.** Identifier for help.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<int32> HelpId;
```

### Property


<!-- auto-summary:fields:Property -->

> **Summary.** Numeric value for property.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Property;
```

### AccessorySlot


<!-- auto-summary:fields:AccessorySlot -->

> **Summary.** Numeric value for accessory slot.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 AccessorySlot;
```

### bPictureBook


<!-- auto-summary:fields:bPictureBook -->

> **Summary.** Boolean flag for picture book.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bPictureBook;
```

### MiningPlace


<!-- auto-summary:fields:MiningPlace -->

> **Summary.** Collection of mining place values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<int32> MiningPlace;
```

### SlotCategory


<!-- auto-summary:fields:SlotCategory -->

> **Summary.** Category or mode used for slot category.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
ESlotCategory SlotCategory;
```

Connected types: [ESlotCategory](ESlotCategory.md).

### RelicExp


<!-- auto-summary:fields:RelicExp -->

> **Summary.** Numeric value for relic exp.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 RelicExp;
```

### Explanation


<!-- auto-summary:fields:Explanation -->

> **Summary.** Text used for explanation.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText Explanation;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | returns | [GetMIAItemInfomation](MIADatabaseFunctionLibrary.md#fn-getmiaiteminfomation) |
