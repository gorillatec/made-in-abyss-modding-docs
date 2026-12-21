# UMIAGA_Player_ClimbAttackBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared ga player climb attack behavior and data; extends ga player base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_ClimbAttackBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_ClimbAttackBase : public UMIAGA_PlayerBase
```

## Inheritance and interfaces

- [UMIAGA_PlayerBase](MIAGA_PlayerBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnWeaponBroken](#fn-onweaponbroken) | callable |
| [GetMontage](#fn-getmontage) | pure |

<a id="fn-onweaponbroken"></a>
### OnWeaponBroken


<!-- auto-summary:methods:OnWeaponBroken -->

> **Summary.** Records that the climbing weapon has broken.

```cpp
UFUNCTION(BlueprintCallable)
void OnWeaponBroken();
```

**Target:** a live `UMIAGA_Player_ClimbAttackBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmontage"></a>
### GetMontage


<!-- auto-summary:methods:GetMontage -->

> **Summary.** Returns nullptr.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
UAnimMontage* GetMontage() const;
```

**Target:** a live `UMIAGA_Player_ClimbAttackBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `UAnimMontage*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### AttackTag


<!-- auto-summary:fields:AttackTag -->

> **Summary.** Gameplay tag for attack tag.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayTag AttackTag;
```
