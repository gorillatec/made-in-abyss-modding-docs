# UMIAGA_RegRopeBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_RegRopeBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_RegRopeBase : public UMIAGA_AISupporterBase
```

## Inheritance and interfaces

- [UMIAGA_AISupporterBase](MIAGA_AISupporterBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnTick](#fn-ontick) | callable |
| [OnStateStarted](#fn-onstatestarted) | callable |
| [OnStateEnded](#fn-onstateended) | callable |
| [OnExpiredTime](#fn-onexpiredtime) | callable |

<a id="fn-ontick"></a>
### OnTick

Header line 33 · C++ access: `private` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnTick(float deltaTime);
```

**Target:** a live `UMIAGA_RegRopeBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onstatestarted"></a>
### OnStateStarted

Header line 37 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnStateStarted(FGameplayTagContainer Tags, FGameplayTagContainer addedTags);
```

**Target:** a live `UMIAGA_RegRopeBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tags` | Input | `FGameplayTagContainer` | — |
| `addedTags` | Input | `FGameplayTagContainer` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onstateended"></a>
### OnStateEnded

Header line 40 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnStateEnded(FGameplayTagContainer Tags, FGameplayTagContainer removedTags);
```

**Target:** a live `UMIAGA_RegRopeBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tags` | Input | `FGameplayTagContainer` | — |
| `removedTags` | Input | `FGameplayTagContainer` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onexpiredtime"></a>
### OnExpiredTime

Header line 44 · C++ access: `private` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnExpiredTime();
```

**Target:** a live `UMIAGA_RegRopeBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### RefGimmick

Header line 17 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
AActor* RefGimmick;
```

### RefHelper

Header line 20 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
UMIARegRopeHelperComponent* RefHelper;
```

Connected types: [UMIARegRopeHelperComponent](MIARegRopeHelperComponent.md).

### RefPlayer

Header line 23 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
AMIAPlayerBase* RefPlayer;
```

Connected types: [AMIAPlayerBase](MIAPlayerBase.md).

### RefHookPointArrow

Header line 26 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
UArrowComponent* RefHookPointArrow;
```
