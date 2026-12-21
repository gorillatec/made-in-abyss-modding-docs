# ULoadScreenWidget

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · LoadingScreen** · Source header

<!-- auto-summary:class -->

> **Summary.** Loading widget with explicit start and end hooks.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FLoadingScreen.LoadScreenWidget">Open this type in the interactive class reference</a>

```cpp
class LOADINGSCREEN_API ULoadScreenWidget : public UUserWidget
```

## Inheritance and interfaces

- `UUserWidget` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [StartLoadScreen](#fn-startloadscreen) | Blueprint implementation event; callable |
| [EndLoadScreen](#fn-endloadscreen) | Blueprint implementation event; callable |

<a id="fn-startloadscreen"></a>
### StartLoadScreen


<!-- auto-summary:methods:StartLoadScreen -->

> **Summary.** Starts the loading-screen widget.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void StartLoadScreen();
```

**Target:** a live `ULoadScreenWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-endloadscreen"></a>
### EndLoadScreen


<!-- auto-summary:methods:EndLoadScreen -->

> **Summary.** Ends and hides the loading-screen widget.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void EndLoadScreen();
```

**Target:** a live `ULoadScreenWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### bWidgetStartWithTickEnabled


<!-- auto-summary:fields:bWidgetStartWithTickEnabled -->

> **Summary.** Whether the widget starts with ticking enabled.

```cpp
UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bWidgetStartWithTickEnabled;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGameInstance](../MadeInAbyss/MIAGameInstance.md) | property | `LoadWidget` |
| [UMIAGameInstance](../MadeInAbyss/MIAGameInstance.md) | property | `LoadWidgetObject` |
