# AMIAGameModeBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGameModeBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAGameModeBase : public AGameModeBase
```

## Inheritance and interfaces

- `AGameModeBase` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [StopPartyVoice](#fn-stoppartyvoice) | callable |
| [PlayReactionVoice](#fn-playreactionvoice) | callable |
| [GetUnconditionalParty](#fn-getunconditionalparty) | pure |
| [GetPartyMember](#fn-getpartymember) | pure |
| [GetParty](#fn-getparty) | pure |
| [GetDefaultPlayerStart](#fn-getdefaultplayerstart) | callable |
| [DeletePartyFromID](#fn-deletepartyfromid) | callable |
| [AddParty](#fn-addparty) | callable |

<a id="fn-stoppartyvoice"></a>
### StopPartyVoice

Header line 44 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void StopPartyVoice();
```

**Target:** a live `AMIAGameModeBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playreactionvoice"></a>
### PlayReactionVoice

Header line 47 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void PlayReactionVoice(const ESupporterVoiceKind Kind, const float Delay);
```

**Target:** a live `AMIAGameModeBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const ESupporterVoiceKind` | [ESupporterVoiceKind](ESupporterVoiceKind.md) |
| `Delay` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getunconditionalparty"></a>
### GetUnconditionalParty

Header line 50 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetUnconditionalParty(TArray<AMIACharacterBase*>& Actors) const;
```

**Target:** a live `AMIAGameModeBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Actors` | Output reference | `TArray<AMIACharacterBase*>&` | [AMIACharacterBase](MIACharacterBase.md) |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getpartymember"></a>
### GetPartyMember

Header line 53 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
AMIACharacterBase* GetPartyMember(int32 CharaID) const;
```

**Target:** a live `AMIAGameModeBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `CharaID` | Input | `int32` | — |
| Return value | Output | `AMIACharacterBase*` | [AMIACharacterBase](MIACharacterBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getparty"></a>
### GetParty

Header line 56 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetParty(bool bPlayerOnly, TArray<AMIACharacterBase*>& Actors) const;
```

**Target:** a live `AMIAGameModeBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bPlayerOnly` | Input | `bool` | — |
| `Actors` | Output reference | `TArray<AMIACharacterBase*>&` | [AMIACharacterBase](MIACharacterBase.md) |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getdefaultplayerstart"></a>
### GetDefaultPlayerStart

Header line 59 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
AActor* GetDefaultPlayerStart(AActor* StartActor);
```

**Target:** a live `AMIAGameModeBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `StartActor` | Input | `AActor*` | — |
| Return value | Output | `AActor*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-deletepartyfromid"></a>
### DeletePartyFromID

Header line 62 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void DeletePartyFromID(int32 ID);
```

**Target:** a live `AMIAGameModeBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addparty"></a>
### AddParty

Header line 65 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void AddParty(int32 Index, AMIACharacterBase* Actor);
```

**Target:** a live `AMIAGameModeBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `int32` | — |
| `Actor` | Input | `AMIACharacterBase*` | [AMIACharacterBase](MIACharacterBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### SignificanceManager

Header line 20 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIASignificanceManagerComponent* SignificanceManager;
```

Connected types: [UMIASignificanceManagerComponent](MIASignificanceManagerComponent.md).

### GimmickManager

Header line 23 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAGimmickManagerComponent* GimmickManager;
```

Connected types: [UMIAGimmickManagerComponent](MIAGimmickManagerComponent.md).

### WeatherManager

Header line 26 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAWeatherManagerComponent* WeatherManager;
```

Connected types: [UMIAWeatherManagerComponent](MIAWeatherManagerComponent.md).

### Party

Header line 29 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<AMIACharacterBase*> Party;
```

Connected types: [AMIACharacterBase](MIACharacterBase.md).

### BattleCalcSettings

Header line 33 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIABattleCalcSettings* BattleCalcSettings;
```

Connected types: [UMIABattleCalcSettings](MIABattleCalcSettings.md).

### OnAddPartyDelegate

Header line 36 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAGameModePartyInOutDelegate OnAddPartyDelegate;
```

Connected types: [FMIAGameModePartyInOutDelegate](MIAGameModePartyInOutDelegateDelegate.md).

### OnDeletePartyDelegate

Header line 39 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAGameModePartyInOutDelegate OnDeletePartyDelegate;
```

Connected types: [FMIAGameModePartyInOutDelegate](MIAGameModePartyInOutDelegateDelegate.md).
