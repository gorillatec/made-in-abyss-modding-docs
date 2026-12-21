# UMIASkillIconWidget

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Displays or manages skill icon interface elements; extends pause user widget.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASkillIconWidget">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIASkillIconWidget : public UPauseUserWidget
```

## Inheritance and interfaces

- [UPauseUserWidget](PauseUserWidget.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetPlateState](#fn-setplatestate) | Blueprint implementation event; callable |
| [SetPlateFocus](#fn-setplatefocus) | Blueprint implementation event; callable |
| [CursorControl](#fn-cursorcontrol) | callable |

<a id="fn-setplatestate"></a>
### SetPlateState


<!-- auto-summary:methods:SetPlateState -->

> **Summary.** Sets or updates plate state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool SetPlateState(const ESkillPlateState State);
```

**Target:** a live `UMIASkillIconWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `State` | Input | `const ESkillPlateState` | [ESkillPlateState](ESkillPlateState.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setplatefocus"></a>
### SetPlateFocus


<!-- auto-summary:methods:SetPlateFocus -->

> **Summary.** Sets or updates plate focus.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool SetPlateFocus(const bool bFlag);
```

**Target:** a live `UMIASkillIconWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bFlag` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-cursorcontrol"></a>
### CursorControl


<!-- auto-summary:methods:CursorControl -->

> **Summary.** Handles cursor control.

```cpp
UFUNCTION(BlueprintCallable)
int32 CursorControl(const EDPadAssign Assign, const bool bRepeat);
```

**Target:** a live `UMIASkillIconWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Assign` | Input | `const EDPadAssign` | [EDPadAssign](EDPadAssign.md) |
| `bRepeat` | Input | `const bool` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### skillId


<!-- auto-summary:fields:skillId -->

> **Summary.** Identifier for skill.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 skillId;
```

### LeftId


<!-- auto-summary:fields:LeftId -->

> **Summary.** Identifier for left.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 LeftId;
```

### RightId


<!-- auto-summary:fields:RightId -->

> **Summary.** Identifier for right.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 RightId;
```

### UpId


<!-- auto-summary:fields:UpId -->

> **Summary.** Identifier for up.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 UpId;
```

### DownId


<!-- auto-summary:fields:DownId -->

> **Summary.** Identifier for down.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 DownId;
```

### RepeatedlyStop


<!-- auto-summary:fields:RepeatedlyStop -->

> **Summary.** Numeric value for repeatedly stop.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 RepeatedlyStop;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIASkillPanelWidget](MIASkillPanelWidget.md) | returns | [GetSkillIconWidget](MIASkillPanelWidget.md#fn-getskilliconwidget) |
| [UMIASkillTreeWidget](MIASkillTreeWidget.md) | property | `SkillIcons` |
| [UMIASkillTreeWidget](MIASkillTreeWidget.md) | returns | [GetSkillIconWidget](MIASkillTreeWidget.md#fn-getskilliconwidget) |
