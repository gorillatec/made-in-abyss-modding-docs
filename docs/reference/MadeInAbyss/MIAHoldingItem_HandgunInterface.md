# UMIAHoldingItem_HandgunInterface

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Interface · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines holding item handgun interface gameplay or editor data and behavior; extends interface.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAHoldingItem_HandgunInterface">Open this type in the interactive class reference</a>

```cpp
class UMIAHoldingItem_HandgunInterface : public UInterface
class IMIAHoldingItem_HandgunInterface : public IInterface
```

## Inheritance and interfaces

- `UInterface` (engine/external)
- `IInterface` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnTakeBulletFromSubBag](#fn-ontakebulletfromsubbag) | overridable native event; callable |
| [OnTakeBulletFromChamber](#fn-ontakebulletfromchamber) | overridable native event; callable |
| [OnSetBulletToChamber](#fn-onsetbullettochamber) | overridable native event; callable |
| [OnPutBulletInSubBag](#fn-onputbulletinsubbag) | overridable native event; callable |
| [OnPreReload](#fn-onprereload) | overridable native event; callable |
| [OnPostReload](#fn-onpostreload) | overridable native event; callable |

<a id="fn-ontakebulletfromsubbag"></a>
### OnTakeBulletFromSubBag


<!-- auto-summary:methods:OnTakeBulletFromSubBag -->

> **Summary.** Handles the take bullet from sub bag event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnTakeBulletFromSubBag(int32 BulletID);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `BulletID` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ontakebulletfromchamber"></a>
### OnTakeBulletFromChamber


<!-- auto-summary:methods:OnTakeBulletFromChamber -->

> **Summary.** Handles the take bullet from chamber event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnTakeBulletFromChamber(int32 BulletID);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `BulletID` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onsetbullettochamber"></a>
### OnSetBulletToChamber


<!-- auto-summary:methods:OnSetBulletToChamber -->

> **Summary.** Handles the set bullet to chamber event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnSetBulletToChamber();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onputbulletinsubbag"></a>
### OnPutBulletInSubBag


<!-- auto-summary:methods:OnPutBulletInSubBag -->

> **Summary.** Handles the put bullet in sub bag event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnPutBulletInSubBag();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onprereload"></a>
### OnPreReload


<!-- auto-summary:methods:OnPreReload -->

> **Summary.** Handles the pre reload event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnPreReload(bool bChangeBullet, float PlayRate);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bChangeBullet` | Input | `bool` | — |
| `PlayRate` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onpostreload"></a>
### OnPostReload


<!-- auto-summary:methods:OnPostReload -->

> **Summary.** Handles the post reload event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnPostReload();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
