# UMIASkillTreeWidget

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Displays or manages skill tree interface elements; extends pause user widget.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASkillTreeWidget">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIASkillTreeWidget : public UPauseUserWidget
```

## Inheritance and interfaces

- [UPauseUserWidget](PauseUserWidget.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [GetSkillIconWidget](#fn-getskilliconwidget) | callable |
| [CollectSkillIcons](#fn-collectskillicons) | callable |

<a id="fn-getskilliconwidget"></a>
### GetSkillIconWidget


<!-- auto-summary:methods:GetSkillIconWidget -->

> **Summary.** Returns skill icon widget data or state.

```cpp
UFUNCTION(BlueprintCallable)
UMIASkillIconWidget* GetSkillIconWidget(const int32 ID);
```

**Target:** a live `UMIASkillTreeWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `UMIASkillIconWidget*` | [UMIASkillIconWidget](MIASkillIconWidget.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-collectskillicons"></a>
### CollectSkillIcons


<!-- auto-summary:methods:CollectSkillIcons -->

> **Summary.** Handles collect skill icons.

```cpp
UFUNCTION(BlueprintCallable)
bool CollectSkillIcons(const UPanelWidget* Panel);
```

**Target:** a live `UMIASkillTreeWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Panel` | Input | `const UPanelWidget*` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### SubCategory


<!-- auto-summary:fields:SubCategory -->

> **Summary.** Category or mode used for sub category.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
ESkillSubCategory SubCategory;
```

Connected types: [ESkillSubCategory](ESkillSubCategory.md).

### SkillIcons


<!-- auto-summary:fields:SkillIcons -->

> **Summary.** Lookup table for skill icons.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
TMap<int32, UMIASkillIconWidget*> SkillIcons;
```

Connected types: [UMIASkillIconWidget](MIASkillIconWidget.md).

### SkillLinks


<!-- auto-summary:fields:SkillLinks -->

> **Summary.** Collection of skill links values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
TArray<UMIASkillLinkWidget*> SkillLinks;
```

Connected types: [UMIASkillLinkWidget](MIASkillLinkWidget.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIASkillPanelWidget](MIASkillPanelWidget.md) | property | `SkillTrees` |
