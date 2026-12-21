# AMIAAISupporterBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared artificial intelligence supporter behavior and data; extends artificial intelligence character base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAAISupporterBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAAISupporterBase : public AMIAAICharacterBase
```

## Inheritance and interfaces

- [AMIAAICharacterBase](MIAAICharacterBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [StorePoseSnapshot](#fn-storeposesnapshot) | callable |
| [ShowProp](#fn-showprop) | Blueprint implementation event; callable |
| [ShowAndTeleport](#fn-showandteleport) | callable |
| [RestorePitchRoll](#fn-restorepitchroll) | callable |
| [OnSupporterTeleport](#fn-onsupporterteleport) | overridable native event; callable |
| [OnResurrection](#fn-onresurrection) | Blueprint implementation event; callable |
| [HeadLightOnOff](#fn-headlightonoff) | callable |
| [FindTeleportableLocation](#fn-findteleportablelocation) | callable |
| [ComboLottery](#fn-combolottery) | callable |
| [CalcDamage](#fn-calcdamage) | callable |

<a id="fn-storeposesnapshot"></a>
### StorePoseSnapshot


<!-- auto-summary:methods:StorePoseSnapshot -->

> **Summary.** Saves the referenced animation instance’s current pose under the fixed PoseSnapshot name.

```cpp
UFUNCTION(BlueprintCallable)
void StorePoseSnapshot();
```

**Target:** a live `AMIAAISupporterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-showprop"></a>
### ShowProp


<!-- auto-summary:methods:ShowProp -->

> **Summary.** Shows prop in the current view.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void ShowProp(const int32 Chunk, const bool Show);
```

**Target:** a live `AMIAAISupporterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Chunk` | Input | `const int32` | — |
| `Show` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-showandteleport"></a>
### ShowAndTeleport


<!-- auto-summary:methods:ShowAndTeleport -->

> **Summary.** Moves the supporter to a navigable location near its player and then displays it.

```cpp
UFUNCTION(BlueprintCallable)
void ShowAndTeleport(const AActor* Target);
```

**Target:** a live `AMIAAISupporterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Target` | Input | `const AActor*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-restorepitchroll"></a>
### RestorePitchRoll


<!-- auto-summary:methods:RestorePitchRoll -->

> **Summary.** Restores pitch roll.

```cpp
UFUNCTION(BlueprintCallable)
void RestorePitchRoll();
```

**Target:** a live `AMIAAISupporterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onsupporterteleport"></a>
### OnSupporterTeleport


<!-- auto-summary:methods:OnSupporterTeleport -->

> **Summary.** Handles the supporter teleport event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnSupporterTeleport(const FVector Location);
```

**Target:** a live `AMIAAISupporterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Location` | Input | `const FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onresurrection"></a>
### OnResurrection


<!-- auto-summary:methods:OnResurrection -->

> **Summary.** Handles the resurrection event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnResurrection();
```

**Target:** a live `AMIAAISupporterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-headlightonoff"></a>
### HeadLightOnOff


<!-- auto-summary:methods:HeadLightOnOff -->

> **Summary.** Handles head light on off.

```cpp
UFUNCTION(BlueprintCallable)
void HeadLightOnOff();
```

**Target:** a live `AMIAAISupporterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-findteleportablelocation"></a>
### FindTeleportableLocation


<!-- auto-summary:methods:FindTeleportableLocation -->

> **Summary.** Finds teleportable location.

```cpp
UFUNCTION(BlueprintCallable)
bool FindTeleportableLocation(FVector& OutLocation);
```

**Target:** a live `AMIAAISupporterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OutLocation` | Output reference | `FVector&` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-combolottery"></a>
### ComboLottery


<!-- auto-summary:methods:ComboLottery -->

> **Summary.** Handles combo lottery.

```cpp
UFUNCTION(BlueprintCallable)
int32 ComboLottery();
```

**Target:** a live `AMIAAISupporterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-calcdamage"></a>
### CalcDamage


<!-- auto-summary:methods:CalcDamage -->

> **Summary.** Calculates damage.

```cpp
UFUNCTION(BlueprintCallable)
void CalcDamage(EMIADamageResultEnum& OutPin, float damageAmount, TSubclassOf<UDamageType> DamageTypeClass, AActor* DamageCauser);
```

**Target:** a live `AMIAAISupporterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OutPin` | Output reference | `EMIADamageResultEnum&` | [EMIADamageResultEnum](EMIADamageResultEnum.md) |
| `damageAmount` | Input | `float` | — |
| `DamageTypeClass` | Input | `TSubclassOf<UDamageType>` | — |
| `DamageCauser` | Input | `AActor*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### SupporterID


<!-- auto-summary:fields:SupporterID -->

> **Summary.** Identifier for supporter.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 SupporterID;
```

### Index


<!-- auto-summary:fields:Index -->

> **Summary.** Position of the selected entry in its collection.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Index;
```

### Name


<!-- auto-summary:fields:Name -->

> **Summary.** Text used for name.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText Name;
```

### CharaID


<!-- auto-summary:fields:CharaID -->

> **Summary.** Identifier for chara.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 CharaID;
```

### bIsAppearance


<!-- auto-summary:fields:bIsAppearance -->

> **Summary.** Indicates whether the object is marked appearance.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsAppearance;
```

### ResurrectionTime


<!-- auto-summary:fields:ResurrectionTime -->

> **Summary.** Timing value for resurrection time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ResurrectionTime;
```

### ResurrectionTimer


<!-- auto-summary:fields:ResurrectionTimer -->

> **Summary.** Timing value for resurrection timer.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ResurrectionTimer;
```

### CheckHeadLightTimer


<!-- auto-summary:fields:CheckHeadLightTimer -->

> **Summary.** Timing value for check head light timer.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CheckHeadLightTimer;
```

### CheckCrouchTimer


<!-- auto-summary:fields:CheckCrouchTimer -->

> **Summary.** Timing value for check crouch timer.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CheckCrouchTimer;
```

### CrouchingStartAsset


<!-- auto-summary:fields:CrouchingStartAsset -->

> **Summary.** Reference to the crouching start asset object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* CrouchingStartAsset;
```

### CrouchingEndAsset


<!-- auto-summary:fields:CrouchingEndAsset -->

> **Summary.** Reference to the crouching end asset object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* CrouchingEndAsset;
```

### ExplorerManager


<!-- auto-summary:fields:ExplorerManager -->

> **Summary.** Stored explorer manager value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAExplorerManager ExplorerManager;
```

Connected types: [FMIAExplorerManager](MIAExplorerManager.md).

### Parameter


<!-- auto-summary:fields:Parameter -->

> **Summary.** Stored parameter value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIALvParameter Parameter;
```

Connected types: [FMIALvParameter](MIALvParameter.md).

### ModularCharacterComponent


<!-- auto-summary:fields:ModularCharacterComponent -->

> **Summary.** Reference to the modular character component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAModularCharacterComponent* ModularCharacterComponent;
```

Connected types: [UMIAModularCharacterComponent](MIAModularCharacterComponent.md).

### FacialManagerComponent


<!-- auto-summary:fields:FacialManagerComponent -->

> **Summary.** Reference to the facial manager component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAFacialManagerComponent* FacialManagerComponent;
```

Connected types: [UMIAFacialManagerComponent](MIAFacialManagerComponent.md).

### WaterSurfaceEffectComponent


<!-- auto-summary:fields:WaterSurfaceEffectComponent -->

> **Summary.** Reference to the water surface effect component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAWaterSurfaceEffectComponent* WaterSurfaceEffectComponent;
```

Connected types: [UMIAWaterSurfaceEffectComponent](MIAWaterSurfaceEffectComponent.md).

### BloodyExpressionComponent


<!-- auto-summary:fields:BloodyExpressionComponent -->

> **Summary.** Reference to the bloody expression component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIABloodyExpressionComponent* BloodyExpressionComponent;
```

Connected types: [UMIABloodyExpressionComponent](MIABloodyExpressionComponent.md).

### USoundVowelComponent


<!-- auto-summary:fields:USoundVowelComponent -->

> **Summary.** Reference to the u sound vowel component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UUSoundVowelComponent* USoundVowelComponent;
```

Connected types: [UUSoundVowelComponent](../USoundPlugin/USoundVowelComponent.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerBase](MIAPlayerBase.md) | returns | [GetSupporterReg](MIAPlayerBase.md#fn-getsupporterreg) |
| [FMIAModularCharaSetting](MIAModularCharaSetting.md) | property | `SupporterClass` |
| [UMIAGA_AISupporterBase](MIAGA_AISupporterBase.md) | property | `RefSupporter` |
| [UMIAGA_Player_RegRopeActionBase](MIAGA_Player_RegRopeActionBase.md) | property | `RefReg` |
| [UMIAGA_Player_RegRopeBase](MIAGA_Player_RegRopeBase.md) | property | `RefReg` |
