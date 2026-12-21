# UMIABloodyExpressionComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Adds bloody expression behavior to its owning actor; extends actor component.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIABloodyExpressionComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIABloodyExpressionComponent : public UActorComponent
```

## Inheritance and interfaces

- `UActorComponent` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [StopBloodDecalSpawn](#fn-stopblooddecalspawn) | callable |
| [StartBloodDecalSpawn](#fn-startblooddecalspawn) | callable |
| [OnModCharaCompleted](#fn-onmodcharacompleted) | callable |
| [IsBleedingFromFace](#fn-isbleedingfromface) | pure |
| [BleedOnOff](#fn-bleedonoff) | callable |
| [BleedFromLeg](#fn-bleedfromleg) | callable |
| [BleedFromFace](#fn-bleedfromface) | callable |
| [BleedFromBody](#fn-bleedfrombody) | callable |
| [BleedFromArm](#fn-bleedfromarm) | callable |

<a id="fn-stopblooddecalspawn"></a>
### StopBloodDecalSpawn


<!-- auto-summary:methods:StopBloodDecalSpawn -->

> **Summary.** Stops blood decal spawn.

```cpp
UFUNCTION(BlueprintCallable)
void StopBloodDecalSpawn();
```

**Target:** a live `UMIABloodyExpressionComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-startblooddecalspawn"></a>
### StartBloodDecalSpawn


<!-- auto-summary:methods:StartBloodDecalSpawn -->

> **Summary.** Starts blood decal spawn.

```cpp
UFUNCTION(BlueprintCallable)
void StartBloodDecalSpawn(bool bForceSpawn);
```

**Target:** a live `UMIABloodyExpressionComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bForceSpawn` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onmodcharacompleted"></a>
### OnModCharaCompleted


<!-- auto-summary:methods:OnModCharaCompleted -->

> **Summary.** Rebuilds the four BloodAlpha faders with the native face names and blood slot patterns.

```cpp
UFUNCTION(BlueprintCallable)
void OnModCharaCompleted();
```

**Target:** a live `UMIABloodyExpressionComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isbleedingfromface"></a>
### IsBleedingFromFace


<!-- auto-summary:methods:IsBleedingFromFace -->

> **Summary.** Reports whether bleeding from face is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsBleedingFromFace() const;
```

**Target:** a live `UMIABloodyExpressionComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bleedonoff"></a>
### BleedOnOff


<!-- auto-summary:methods:BleedOnOff -->

> **Summary.** Handles bleed on off.

```cpp
UFUNCTION(BlueprintCallable)
void BleedOnOff(bool bOnOff, bool bBleedingFromFace, bool bBleedingFromArm, bool bBleedingFromLeg, bool bBleedingFromBody, float FadeTime);
```

**Target:** a live `UMIABloodyExpressionComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bOnOff` | Input | `bool` | — |
| `bBleedingFromFace` | Input | `bool` | — |
| `bBleedingFromArm` | Input | `bool` | — |
| `bBleedingFromLeg` | Input | `bool` | — |
| `bBleedingFromBody` | Input | `bool` | — |
| `FadeTime` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bleedfromleg"></a>
### BleedFromLeg


<!-- auto-summary:methods:BleedFromLeg -->

> **Summary.** Handles bleed from leg.

```cpp
UFUNCTION(BlueprintCallable)
void BleedFromLeg(bool bOnOff, float FadeTime);
```

**Target:** a live `UMIABloodyExpressionComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bOnOff` | Input | `bool` | — |
| `FadeTime` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bleedfromface"></a>
### BleedFromFace


<!-- auto-summary:methods:BleedFromFace -->

> **Summary.** Handles bleed from face.

```cpp
UFUNCTION(BlueprintCallable)
void BleedFromFace(bool bOnOff, float FadeTime);
```

**Target:** a live `UMIABloodyExpressionComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bOnOff` | Input | `bool` | — |
| `FadeTime` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bleedfrombody"></a>
### BleedFromBody


<!-- auto-summary:methods:BleedFromBody -->

> **Summary.** Handles bleed from body.

```cpp
UFUNCTION(BlueprintCallable)
void BleedFromBody(bool bOnOff, float FadeTime);
```

**Target:** a live `UMIABloodyExpressionComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bOnOff` | Input | `bool` | — |
| `FadeTime` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bleedfromarm"></a>
### BleedFromArm


<!-- auto-summary:methods:BleedFromArm -->

> **Summary.** Handles bleed from arm.

```cpp
UFUNCTION(BlueprintCallable)
void BleedFromArm(bool bOnOff, float FadeTime);
```

**Target:** a live `UMIABloodyExpressionComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bOnOff` | Input | `bool` | — |
| `FadeTime` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### BloodDecalSpawnDelayRandomMin


<!-- auto-summary:fields:BloodDecalSpawnDelayRandomMin -->

> **Summary.** Numeric value for blood decal spawn delay random min.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float BloodDecalSpawnDelayRandomMin;
```

### BloodDecalSpawnDelayRandomMax


<!-- auto-summary:fields:BloodDecalSpawnDelayRandomMax -->

> **Summary.** Numeric value for blood decal spawn delay random max.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float BloodDecalSpawnDelayRandomMax;
```

### BloodDecalSize


<!-- auto-summary:fields:BloodDecalSize -->

> **Summary.** Number or size of blood decal size.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector BloodDecalSize;
```

### BloodDecalMaterials


<!-- auto-summary:fields:BloodDecalMaterials -->

> **Summary.** Collection of blood decal materials values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<UMaterialInstance*> BloodDecalMaterials;
```

### MaterialFaders


<!-- auto-summary:fields:MaterialFaders -->

> **Summary.** Collection of material faders values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIABloodyExpressionMaterialFader> MaterialFaders;
```

Connected types: [FMIABloodyExpressionMaterialFader](MIABloodyExpressionMaterialFader.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAAISupporterBase](MIAAISupporterBase.md) | property | `BloodyExpressionComponent` |
| [AMIACaptureCharacter](MIACaptureCharacter.md) | property | `BloodyExpressionComponent` |
| [AMIASeekerBase](MIASeekerBase.md) | property | `BloodyExpressionComponent` |
| [UMIACharacterInterface](MIACharacterInterface.md) | returns | [GetBloodyExpressionComponent](MIACharacterInterface.md#fn-getbloodyexpressioncomponent) |
