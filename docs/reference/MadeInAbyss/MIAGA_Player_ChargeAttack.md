# UMIAGA_Player_ChargeAttack

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_ChargeAttack">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_ChargeAttack : public UMIAGA_Player_AttackBase
```

## Inheritance and interfaces

- [UMIAGA_Player_AttackBase](MIAGA_Player_AttackBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnTick](#fn-ontick) | callable |

<a id="fn-ontick"></a>
### OnTick

Header line 29 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnTick(float deltaTime);
```

**Target:** a live `UMIAGA_Player_ChargeAttack` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### ChargingMontage

Header line 13 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* ChargingMontage;
```

### FullChargedMontage

Header line 16 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* FullChargedMontage;
```

### CrntMontage

Header line 20 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* CrntMontage;
```

### RefAnimInst

Header line 23 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAAnimSeekerBase* RefAnimInst;
```

Connected types: [UMIAAnimSeekerBase](MIAAnimSeekerBase.md).
