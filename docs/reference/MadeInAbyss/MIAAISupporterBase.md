# AMIAAISupporterBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 80 · C++ access: `public` · callable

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

Header line 83 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 86 · C++ access: `public` · callable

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

Header line 89 · C++ access: `public` · callable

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

Header line 92 · C++ access: `public` · overridable native event; callable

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

Header line 95 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 98 · C++ access: `public` · callable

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

Header line 101 · C++ access: `public` · callable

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

Header line 104 · C++ access: `public` · callable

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

Header line 107 · C++ access: `public` · callable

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

Header line 24 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 SupporterID;
```

### Index

Header line 27 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Index;
```

### Name

Header line 30 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText Name;
```

### CharaID

Header line 33 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 CharaID;
```

### bIsAppearance

Header line 36 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsAppearance;
```

### ResurrectionTime

Header line 39 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ResurrectionTime;
```

### ResurrectionTimer

Header line 42 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ResurrectionTimer;
```

### CheckHeadLightTimer

Header line 45 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CheckHeadLightTimer;
```

### CheckCrouchTimer

Header line 48 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CheckCrouchTimer;
```

### CrouchingStartAsset

Header line 51 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* CrouchingStartAsset;
```

### CrouchingEndAsset

Header line 54 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* CrouchingEndAsset;
```

### ExplorerManager

Header line 57 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAExplorerManager ExplorerManager;
```

Connected types: [FMIAExplorerManager](MIAExplorerManager.md).

### Parameter

Header line 60 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIALvParameter Parameter;
```

Connected types: [FMIALvParameter](MIALvParameter.md).

### ModularCharacterComponent

Header line 63 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAModularCharacterComponent* ModularCharacterComponent;
```

Connected types: [UMIAModularCharacterComponent](MIAModularCharacterComponent.md).

### FacialManagerComponent

Header line 66 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAFacialManagerComponent* FacialManagerComponent;
```

Connected types: [UMIAFacialManagerComponent](MIAFacialManagerComponent.md).

### WaterSurfaceEffectComponent

Header line 69 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAWaterSurfaceEffectComponent* WaterSurfaceEffectComponent;
```

Connected types: [UMIAWaterSurfaceEffectComponent](MIAWaterSurfaceEffectComponent.md).

### BloodyExpressionComponent

Header line 72 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIABloodyExpressionComponent* BloodyExpressionComponent;
```

Connected types: [UMIABloodyExpressionComponent](MIABloodyExpressionComponent.md).

### USoundVowelComponent

Header line 75 · C++ `public` · read/write in Blueprint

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
