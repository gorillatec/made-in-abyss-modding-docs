# FMIALocationDescription

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups location description fields including explanation, identifier into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIALocationDescription">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIALocationDescription : public FTableRowBase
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

### SubId


<!-- auto-summary:fields:SubId -->

> **Summary.** Identifier for sub.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 SubId;
```

### Explanation


<!-- auto-summary:fields:Explanation -->

> **Summary.** Text used for explanation.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText Explanation;
```
