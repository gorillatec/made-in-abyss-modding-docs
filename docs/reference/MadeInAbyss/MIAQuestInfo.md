# FMIAQuestInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups quest information fields including b repeat flg, category into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAQuestInfo">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIAQuestInfo : public FTableRowBase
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

### Name


<!-- auto-summary:fields:Name -->

> **Summary.** Text used for name.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText Name;
```

### ClearedId


<!-- auto-summary:fields:ClearedId -->

> **Summary.** Identifier for cleared.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ClearedId;
```

### Whistle


<!-- auto-summary:fields:Whistle -->

> **Summary.** Category or mode used for whistle.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EWhistleRank Whistle;
```

Connected types: [EWhistleRank](EWhistleRank.md).

### Kind


<!-- auto-summary:fields:Kind -->

> **Summary.** Category or mode used for kind.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EQuestKind Kind;
```

Connected types: [EQuestKind](EQuestKind.md).

### Category


<!-- auto-summary:fields:Category -->

> **Summary.** Category or mode used for category.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EQuestCategory Category;
```

Connected types: [EQuestCategory](EQuestCategory.md).

### Terms


<!-- auto-summary:fields:Terms -->

> **Summary.** Category or mode used for terms.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EQuestTerms Terms;
```

Connected types: [EQuestTerms](EQuestTerms.md).

### bRepeatFlg


<!-- auto-summary:fields:bRepeatFlg -->

> **Summary.** Boolean flag for repeat flg.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bRepeatFlg;
```

### KindIcon


<!-- auto-summary:fields:KindIcon -->

> **Summary.** Category or mode used for kind icon.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EQuestKindIcon KindIcon;
```

Connected types: [EQuestKindIcon](EQuestKindIcon.md).

### TargetItems


<!-- auto-summary:fields:TargetItems -->

> **Summary.** Collection of target items values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAQuestTargetInfo> TargetItems;
```

Connected types: [FMIAQuestTargetInfo](MIAQuestTargetInfo.md).

### TargetEnemies


<!-- auto-summary:fields:TargetEnemies -->

> **Summary.** Collection of target enemies values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAQuestTargetInfo> TargetEnemies;
```

Connected types: [FMIAQuestTargetInfo](MIAQuestTargetInfo.md).

### MapNo


<!-- auto-summary:fields:MapNo -->

> **Summary.** Numeric value for map no.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 MapNo;
```

### SurveyCount


<!-- auto-summary:fields:SurveyCount -->

> **Summary.** Number of survey.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 SurveyCount;
```

### ClearTermsText


<!-- auto-summary:fields:ClearTermsText -->

> **Summary.** Text used for clear terms text.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText ClearTermsText;
```

### RewardMoney


<!-- auto-summary:fields:RewardMoney -->

> **Summary.** Numeric value for reward money.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 RewardMoney;
```

### RewardExperiences


<!-- auto-summary:fields:RewardExperiences -->

> **Summary.** Numeric value for reward experiences.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 RewardExperiences;
```

### RewardItems


<!-- auto-summary:fields:RewardItems -->

> **Summary.** Collection of reward items values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAItem> RewardItems;
```

Connected types: [FMIAItem](MIAItem.md).

### ClientId


<!-- auto-summary:fields:ClientId -->

> **Summary.** Identifier for client.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ClientId;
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
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | returns | [GetMIAQuestInfo](MIADatabaseFunctionLibrary.md#fn-getmiaquestinfo) |
