# FMIAQuestInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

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

Header line 17 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ID;
```

### SortId

Header line 20 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 SortId;
```

### Name

Header line 23 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText Name;
```

### ClearedId

Header line 26 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ClearedId;
```

### Whistle

Header line 29 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EWhistleRank Whistle;
```

Connected types: [EWhistleRank](EWhistleRank.md).

### Kind

Header line 32 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EQuestKind Kind;
```

Connected types: [EQuestKind](EQuestKind.md).

### Category

Header line 35 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EQuestCategory Category;
```

Connected types: [EQuestCategory](EQuestCategory.md).

### Terms

Header line 38 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EQuestTerms Terms;
```

Connected types: [EQuestTerms](EQuestTerms.md).

### bRepeatFlg

Header line 41 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bRepeatFlg;
```

### KindIcon

Header line 44 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EQuestKindIcon KindIcon;
```

Connected types: [EQuestKindIcon](EQuestKindIcon.md).

### TargetItems

Header line 47 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAQuestTargetInfo> TargetItems;
```

Connected types: [FMIAQuestTargetInfo](MIAQuestTargetInfo.md).

### TargetEnemies

Header line 50 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAQuestTargetInfo> TargetEnemies;
```

Connected types: [FMIAQuestTargetInfo](MIAQuestTargetInfo.md).

### MapNo

Header line 53 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 MapNo;
```

### SurveyCount

Header line 56 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 SurveyCount;
```

### ClearTermsText

Header line 59 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText ClearTermsText;
```

### RewardMoney

Header line 62 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 RewardMoney;
```

### RewardExperiences

Header line 65 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 RewardExperiences;
```

### RewardItems

Header line 68 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAItem> RewardItems;
```

Connected types: [FMIAItem](MIAItem.md).

### ClientId

Header line 71 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ClientId;
```

### Explanation

Header line 74 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText Explanation;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | returns | [GetMIAQuestInfo](MIADatabaseFunctionLibrary.md#fn-getmiaquestinfo) |
