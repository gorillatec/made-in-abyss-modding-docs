# UMIAGA_Player_AbyssCursing_Bleeding

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for ga player abyss cursing bleeding.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_AbyssCursing_Bleeding">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_AbyssCursing_Bleeding : public UMIAGA_PlayerBase
```

## Inheritance and interfaces

- [UMIAGA_PlayerBase](MIAGA_PlayerBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnTick](#fn-ontick) | callable |

<a id="fn-ontick"></a>
### OnTick


<!-- auto-summary:methods:OnTick -->

> **Summary.** Handles the tick event.

```cpp
UFUNCTION(BlueprintCallable)
void OnTick(float deltaTime);
```

**Target:** a live `UMIAGA_Player_AbyssCursing_Bleeding` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `float` | — |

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

### StartScale


<!-- auto-summary:fields:StartScale -->

> **Summary.** Rate or multiplier for start scale.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float StartScale;
```

### SpreadTime


<!-- auto-summary:fields:SpreadTime -->

> **Summary.** Timing value for spread time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SpreadTime;
```

### EasingFunc


<!-- auto-summary:fields:EasingFunc -->

> **Summary.** Stored easing func value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TEnumAsByte<EEasingFunc::Type> EasingFunc;
```

Connected types: [Type](../CascadeExtensionPlugin/ESpaceAxis.md).

### Level5BloodDecalMaterials


<!-- auto-summary:fields:Level5BloodDecalMaterials -->

> **Summary.** Collection of level5 blood decal materials values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<UMaterialInstance*> Level5BloodDecalMaterials;
```

### Level4BloodDecalMaterials


<!-- auto-summary:fields:Level4BloodDecalMaterials -->

> **Summary.** Collection of level4 blood decal materials values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<UMaterialInstance*> Level4BloodDecalMaterials;
```
