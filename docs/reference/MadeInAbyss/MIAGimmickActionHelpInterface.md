# UMIAGimmickActionHelpInterface

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Interface · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines gimmick action help interface gameplay or editor data and behavior; extends interface.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGimmickActionHelpInterface">Open this type in the interactive class reference</a>

```cpp
class UMIAGimmickActionHelpInterface : public UInterface
class IMIAGimmickActionHelpInterface : public IInterface
```

## Inheritance and interfaces

- `UInterface` (engine/external)
- `IInterface` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [Show](#fn-show) | overridable native event; callable |
| [IsOpenedHelp](#fn-isopenedhelp) | overridable native event; callable |
| [IsGrayoutHelp](#fn-isgrayouthelp) | overridable native event; pure (UE4 const/output rule) |
| [Hide](#fn-hide) | overridable native event; callable |
| [GrayoutHelp](#fn-grayouthelp) | overridable native event; callable |

<a id="fn-show"></a>
### Show


<!-- auto-summary:methods:Show -->

> **Summary.** Performs the show operation.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void Show(EGimmickInput gimmickInput, const FText& HelpText);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `gimmickInput` | Input | `EGimmickInput` | [EGimmickInput](EGimmickInput.md) |
| `HelpText` | Input | `const FText&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isopenedhelp"></a>
### IsOpenedHelp


<!-- auto-summary:methods:IsOpenedHelp -->

> **Summary.** Reports whether the requested condition is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool IsOpenedHelp();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isgrayouthelp"></a>
### IsGrayoutHelp


<!-- auto-summary:methods:IsGrayoutHelp -->

> **Summary.** Reports whether grayout help is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool IsGrayoutHelp() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-hide"></a>
### Hide


<!-- auto-summary:methods:Hide -->

> **Summary.** Performs the hide operation.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void Hide(bool bImmediately);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bImmediately` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-grayouthelp"></a>
### GrayoutHelp


<!-- auto-summary:methods:GrayoutHelp -->

> **Summary.** Performs grayout help using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void GrayoutHelp(bool bFlag);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bFlag` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
