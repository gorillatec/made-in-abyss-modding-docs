# FMIACookingRecipeInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups cooking recipe information fields including detoxification, identifier into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIACookingRecipeInfo">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIACookingRecipeInfo : public FTableRowBase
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

### Index


<!-- auto-summary:fields:Index -->

> **Summary.** Position of the selected entry in its collection.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Index;
```

### SortId


<!-- auto-summary:fields:SortId -->

> **Summary.** Identifier for sort.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 SortId;
```

### skillId


<!-- auto-summary:fields:skillId -->

> **Summary.** Identifier for skill.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 skillId;
```

### Materials


<!-- auto-summary:fields:Materials -->

> **Summary.** Collection of materials values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIANumItem> Materials;
```

Connected types: [FMIANumItem](MIANumItem.md).

### RecoveryLife


<!-- auto-summary:fields:RecoveryLife -->

> **Summary.** Numeric value for recovery life.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RecoveryLife;
```

### RecoverySatiety


<!-- auto-summary:fields:RecoverySatiety -->

> **Summary.** Numeric value for recovery satiety.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RecoverySatiety;
```

### RecoveryStamina


<!-- auto-summary:fields:RecoveryStamina -->

> **Summary.** Numeric value for recovery stamina.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RecoveryStamina;
```

### Detoxification


<!-- auto-summary:fields:Detoxification -->

> **Summary.** Numeric value for detoxification.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Detoxification;
```

### MakeSeNo


<!-- auto-summary:fields:MakeSeNo -->

> **Summary.** Numeric value for make se no.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 MakeSeNo;
```

### ScentComment


<!-- auto-summary:fields:ScentComment -->

> **Summary.** Text used for scent comment.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText ScentComment;
```

### MioEvaluation


<!-- auto-summary:fields:MioEvaluation -->

> **Summary.** Numeric value for mio evaluation.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 MioEvaluation;
```

### MioEvaluateText


<!-- auto-summary:fields:MioEvaluateText -->

> **Summary.** Text used for mio evaluate text.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText MioEvaluateText;
```

### MioEvaluateVoice


<!-- auto-summary:fields:MioEvaluateVoice -->

> **Summary.** Numeric value for mio evaluate voice.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 MioEvaluateVoice;
```

### NanachiEvaluation


<!-- auto-summary:fields:NanachiEvaluation -->

> **Summary.** Numeric value for nanachi evaluation.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 NanachiEvaluation;
```

### NanachiEvaluateText


<!-- auto-summary:fields:NanachiEvaluateText -->

> **Summary.** Text used for nanachi evaluate text.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText NanachiEvaluateText;
```

### NanachiEvaluateVoice


<!-- auto-summary:fields:NanachiEvaluateVoice -->

> **Summary.** Numeric value for nanachi evaluate voice.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 NanachiEvaluateVoice;
```

### PopupID


<!-- auto-summary:fields:PopupID -->

> **Summary.** Identifier for popup.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 PopupID;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIACookingControl](MIACookingControl.md) | Input | [GetRecoveryLifeInfo / Info](MIACookingControl.md#fn-getrecoverylifeinfo) |
| [UMIACookingControl](MIACookingControl.md) | Input | [GetRecoverySubgaugeInfo / Info](MIACookingControl.md#fn-getrecoverysubgaugeinfo) |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | returns | [GetMIACookingRecipeInfo](MIADatabaseFunctionLibrary.md#fn-getmiacookingrecipeinfo) |
