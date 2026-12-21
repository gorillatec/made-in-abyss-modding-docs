# FSimpleTabInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups simple tab information fields including identifier list, list cursor into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.SimpleTabInfo">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FSimpleTabInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### IdList


<!-- auto-summary:fields:IdList -->

> **Summary.** Collection of identifier list values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<int32> IdList;
```

### ListCursor


<!-- auto-summary:fields:ListCursor -->

> **Summary.** Reference to the list cursor object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UListCursor* ListCursor;
```

Connected types: [UListCursor](ListCursor.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | returns | [CreateSyntheticTabInfo](MIAMenuItemListInfomation.md#fn-createsynthetictabinfo) |
| [UMIAQuestControl](MIAQuestControl.md) | Input reference (UPARAM Ref) | [UpdateQuestTabInfo / Tab](MIAQuestControl.md#fn-updatequesttabinfo) |
| [UMIAQuestControl](MIAQuestControl.md) | Output reference | [CreateQuestTabInfo / TabInfo](MIAQuestControl.md#fn-createquesttabinfo) |
| [UMIAQuestControl](MIAQuestControl.md) | returns | [CreateAcceptQuestList](MIAQuestControl.md#fn-createacceptquestlist) |
