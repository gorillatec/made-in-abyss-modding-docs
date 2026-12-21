# ULatentAutomationCommand

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · AngelscriptCode** · Source header

<!-- auto-summary:class -->

> **Summary.** Base for asynchronous automation steps with setup, cleanup, description and update hooks.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FAngelscriptCode.LatentAutomationCommand">Open this type in the interactive class reference</a>

```cpp
class ULatentAutomationCommand : public UObject
```

## Inheritance and interfaces

- `UObject` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [Update](#fn-update) | Blueprint implementation event; callable |
| [Describe](#fn-describe) | Blueprint implementation event; pure (UE4 const/output rule) |
| [Before](#fn-before) | overridable native event; callable |
| [After](#fn-after) | overridable native event; callable |

<a id="fn-update"></a>
### Update


<!-- auto-summary:methods:Update -->

> **Summary.** Advances the command and reports completion.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool Update();
```

**Target:** a live `ULatentAutomationCommand` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-describe"></a>
### Describe


<!-- auto-summary:methods:Describe -->

> **Summary.** Returns a description for the automation runner.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
FString Describe() const;
```

**Target:** a live `ULatentAutomationCommand` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FString` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-before"></a>
### Before


<!-- auto-summary:methods:Before -->

> **Summary.** Runs setup before the latent test step.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void Before();
```

**Target:** a live `ULatentAutomationCommand` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-after"></a>
### After


<!-- auto-summary:methods:After -->

> **Summary.** Runs cleanup after the latent test step.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void After();
```

**Target:** a live `ULatentAutomationCommand` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### World


<!-- auto-summary:fields:World -->

> **Summary.** World in which the latent command runs.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UWorld* World;
```

### bAllowTimeout


<!-- auto-summary:fields:bAllowTimeout -->

> **Summary.** Whether this test step may time out.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bAllowTimeout;
```
