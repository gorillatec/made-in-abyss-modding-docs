# UMIAGA_Player_PutBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared ga player put behavior and data; extends ga player base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_PutBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_PutBase : public UMIAGA_PlayerBase
```

## Inheritance and interfaces

- [UMIAGA_PlayerBase](MIAGA_PlayerBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [PutItem](#fn-putitem) | callable |
| [OnPlayMontageCompleted](#fn-onplaymontagecompleted) | callable |

<a id="fn-putitem"></a>
### PutItem


<!-- auto-summary:methods:PutItem -->

> **Summary.** Performs put item using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void PutItem();
```

**Target:** a live `UMIAGA_Player_PutBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onplaymontagecompleted"></a>
### OnPlayMontageCompleted


<!-- auto-summary:methods:OnPlayMontageCompleted -->

> **Summary.** Handles the play montage completed event.

```cpp
UFUNCTION(BlueprintCallable)
void OnPlayMontageCompleted();
```

**Target:** a live `UMIAGA_Player_PutBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### SSizeMontage


<!-- auto-summary:fields:SSizeMontage -->

> **Summary.** Reference to the s size montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* SSizeMontage;
```

### MSizeMontage


<!-- auto-summary:fields:MSizeMontage -->

> **Summary.** Reference to the m size montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* MSizeMontage;
```

### TorchMontage


<!-- auto-summary:fields:TorchMontage -->

> **Summary.** Reference to the torch montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* TorchMontage;
```

### PlayMontage


<!-- auto-summary:fields:PlayMontage -->

> **Summary.** Reference to the play montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* PlayMontage;
```
