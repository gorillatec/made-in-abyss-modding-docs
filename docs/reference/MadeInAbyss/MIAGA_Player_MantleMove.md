# UMIAGA_Player_MantleMove

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for ga player mantle move.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_MantleMove">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_MantleMove : public UMIAGA_Player_ClimbBase
```

## Inheritance and interfaces

- [UMIAGA_Player_ClimbBase](MIAGA_Player_ClimbBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [Internal_OnTick](#fn-internal_ontick) | callable |

<a id="fn-internal_ontick"></a>
### Internal_OnTick


<!-- auto-summary:methods:Internal_OnTick -->

> **Summary.** Performs internal on tick using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void Internal_OnTick(float deltaTime);
```

**Target:** a live `UMIAGA_Player_MantleMove` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Step50Montage


<!-- auto-summary:fields:Step50Montage -->

> **Summary.** Reference to the step50 montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* Step50Montage;
```

### Step70Montage


<!-- auto-summary:fields:Step70Montage -->

> **Summary.** Reference to the step70 montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* Step70Montage;
```

### Step100Montage


<!-- auto-summary:fields:Step100Montage -->

> **Summary.** Reference to the step100 montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* Step100Montage;
```

### Play_SlotA_Montage


<!-- auto-summary:fields:Play_SlotA_Montage -->

> **Summary.** Reference to the play slot a montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* Play_SlotA_Montage;
```

### Play_SlotB_Montage


<!-- auto-summary:fields:Play_SlotB_Montage -->

> **Summary.** Reference to the play slot b montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* Play_SlotB_Montage;
```
