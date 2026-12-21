# UMIASkillLinkWidget

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Displays or manages skill link interface elements; extends pause user widget.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASkillLinkWidget">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIASkillLinkWidget : public UPauseUserWidget
```

## Inheritance and interfaces

- [UPauseUserWidget](PauseUserWidget.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetTopLink](#fn-settoplink) | Blueprint implementation event; callable |
| [SetBottomLink](#fn-setbottomlink) | Blueprint implementation event; callable |

<a id="fn-settoplink"></a>
### SetTopLink


<!-- auto-summary:methods:SetTopLink -->

> **Summary.** Sets or updates top link.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool SetTopLink(const bool bFlag);
```

**Target:** a live `UMIASkillLinkWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bFlag` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setbottomlink"></a>
### SetBottomLink


<!-- auto-summary:methods:SetBottomLink -->

> **Summary.** Sets or updates bottom link.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool SetBottomLink(const bool bFlag);
```

**Target:** a live `UMIASkillLinkWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bFlag` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### TopSkillId


<!-- auto-summary:fields:TopSkillId -->

> **Summary.** Identifier for top skill.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 TopSkillId;
```

### BtmSkillId


<!-- auto-summary:fields:BtmSkillId -->

> **Summary.** Identifier for btm skill.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 BtmSkillId;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIASkillTreeWidget](MIASkillTreeWidget.md) | property | `SkillLinks` |
