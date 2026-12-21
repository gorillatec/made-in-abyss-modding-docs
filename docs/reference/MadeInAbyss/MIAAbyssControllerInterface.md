# UMIAAbyssControllerInterface

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Interface · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines abyss controller interface gameplay or editor data and behavior; extends interface.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAAbyssControllerInterface">Open this type in the interactive class reference</a>

```cpp
class UMIAAbyssControllerInterface : public UInterface
class IMIAAbyssControllerInterface : public IInterface
```

## Inheritance and interfaces

- `UInterface` (engine/external)
- `IInterface` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [UpdateSupporterLifeBar](#fn-updatesupporterlifebar) | overridable native event; callable |
| [SetSystemLog](#fn-setsystemlog) | overridable native event; callable |
| [SetSupporterRevival](#fn-setsupporterrevival) | overridable native event; callable |
| [SetSupporterLifeBar](#fn-setsupporterlifebar) | overridable native event; callable |
| [SetSequencerPlayerPause](#fn-setsequencerplayerpause) | overridable native event; callable |
| [SetRegBattleHUD](#fn-setregbattlehud) | overridable native event; callable |
| [SetObtainRelic](#fn-setobtainrelic) | overridable native event; callable |
| [SetMonocleMagnification](#fn-setmonoclemagnification) | overridable native event; callable |
| [SetMonocleEnemyId](#fn-setmonocleenemyid) | overridable native event; callable |
| [SetMonocleAnalysisGaugeRate](#fn-setmonocleanalysisgaugerate) | overridable native event; callable |
| [SetMenuOpenBanFlag](#fn-setmenuopenbanflag) | overridable native event; callable |
| [SetLifeBar](#fn-setlifebar) | overridable native event; callable |
| [SetHoldingKindFlag](#fn-setholdingkindflag) | overridable native event; callable |
| [SetHoldingItemFlag](#fn-setholdingitemflag) | overridable native event; callable |
| [SetGetItemLog](#fn-setgetitemlog) | overridable native event; callable |
| [SetAttentionHelp](#fn-setattentionhelp) | overridable native event; callable |
| [ReleaseSupporterLifeBar](#fn-releasesupporterlifebar) | overridable native event; callable |
| [OptionReflection](#fn-optionreflection) | overridable native event; callable |
| [IsSequencerPlayerPause](#fn-issequencerplayerpause) | overridable native event; pure (UE4 const/output rule) |
| [InitMonocleWidget](#fn-initmonoclewidget) | overridable native event; callable |
| [InitializeSupporterLifeBar](#fn-initializesupporterlifebar) | overridable native event; callable |
| [InitializeLifeBar](#fn-initializelifebar) | overridable native event; callable |
| [ForceCloseRingMenu](#fn-forcecloseringmenu) | overridable native event; callable |
| [DisplayRingMenu](#fn-displayringmenu) | overridable native event; callable |
| [CloseMonocleWidget](#fn-closemonoclewidget) | overridable native event; callable |

<a id="fn-updatesupporterlifebar"></a>
### UpdateSupporterLifeBar


<!-- auto-summary:methods:UpdateSupporterLifeBar -->

> **Summary.** Updates supporter life bar from current game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool UpdateSupporterLifeBar(const int32 Index, const float MaxLife, const float Life);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| `MaxLife` | Input | `const float` | — |
| `Life` | Input | `const float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setsystemlog"></a>
### SetSystemLog


<!-- auto-summary:methods:SetSystemLog -->

> **Summary.** Sets or updates system log.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool SetSystemLog(const FString& Log, const bool bAbnomal, const bool bUnion);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Log` | Input | `const FString&` | — |
| `bAbnomal` | Input | `const bool` | — |
| `bUnion` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setsupporterrevival"></a>
### SetSupporterRevival


<!-- auto-summary:methods:SetSupporterRevival -->

> **Summary.** Sets or updates supporter revival.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool SetSupporterRevival(const int32 Index, const float Rate);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| `Rate` | Input | `const float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setsupporterlifebar"></a>
### SetSupporterLifeBar


<!-- auto-summary:methods:SetSupporterLifeBar -->

> **Summary.** Sets or updates supporter life bar.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool SetSupporterLifeBar(const int32 Index, const float Life, const bool bAnimation);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| `Life` | Input | `const float` | — |
| `bAnimation` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setsequencerplayerpause"></a>
### SetSequencerPlayerPause


<!-- auto-summary:methods:SetSequencerPlayerPause -->

> **Summary.** Sets or updates sequencer player pause.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool SetSequencerPlayerPause(const bool bPause);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bPause` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setregbattlehud"></a>
### SetRegBattleHUD


<!-- auto-summary:methods:SetRegBattleHUD -->

> **Summary.** Sets or updates reg battle hud.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool SetRegBattleHUD(const bool bFlag);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bFlag` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setobtainrelic"></a>
### SetObtainRelic


<!-- auto-summary:methods:SetObtainRelic -->

> **Summary.** Sets or updates obtain relic.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool SetObtainRelic(const int32 ItemId);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemId` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setmonoclemagnification"></a>
### SetMonocleMagnification


<!-- auto-summary:methods:SetMonocleMagnification -->

> **Summary.** Sets or updates monocle magnification.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool SetMonocleMagnification(const float InMagnification);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InMagnification` | Input | `const float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setmonocleenemyid"></a>
### SetMonocleEnemyId


<!-- auto-summary:methods:SetMonocleEnemyId -->

> **Summary.** Sets or updates monocle enemy identifier.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool SetMonocleEnemyId(const int32 EnemyId);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `EnemyId` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setmonocleanalysisgaugerate"></a>
### SetMonocleAnalysisGaugeRate


<!-- auto-summary:methods:SetMonocleAnalysisGaugeRate -->

> **Summary.** Sets or updates monocle analysis gauge rate.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool SetMonocleAnalysisGaugeRate(const float Rate);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Rate` | Input | `const float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setmenuopenbanflag"></a>
### SetMenuOpenBanFlag


<!-- auto-summary:methods:SetMenuOpenBanFlag -->

> **Summary.** Sets or updates menu open ban flag.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool SetMenuOpenBanFlag(const bool bFlag);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bFlag` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setlifebar"></a>
### SetLifeBar


<!-- auto-summary:methods:SetLifeBar -->

> **Summary.** Sets or updates life bar.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool SetLifeBar(const float Life, const bool bAnimation);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Life` | Input | `const float` | — |
| `bAnimation` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setholdingkindflag"></a>
### SetHoldingKindFlag


<!-- auto-summary:methods:SetHoldingKindFlag -->

> **Summary.** Sets or updates holding kind flag.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool SetHoldingKindFlag(const int32 KindMask, const bool bFlag);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `KindMask` | Input | `const int32` | — |
| `bFlag` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setholdingitemflag"></a>
### SetHoldingItemFlag


<!-- auto-summary:methods:SetHoldingItemFlag -->

> **Summary.** Sets or updates holding item flag.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool SetHoldingItemFlag(const bool bFlag);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bFlag` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setgetitemlog"></a>
### SetGetItemLog


<!-- auto-summary:methods:SetGetItemLog -->

> **Summary.** Updates the requested value.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool SetGetItemLog(const int32 ItemId);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemId` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setattentionhelp"></a>
### SetAttentionHelp


<!-- auto-summary:methods:SetAttentionHelp -->

> **Summary.** Sets or updates attention help.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool SetAttentionHelp(const bool bFlag);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bFlag` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-releasesupporterlifebar"></a>
### ReleaseSupporterLifeBar


<!-- auto-summary:methods:ReleaseSupporterLifeBar -->

> **Summary.** Releases supporter life bar data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool ReleaseSupporterLifeBar(const int32 Index);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-optionreflection"></a>
### OptionReflection


<!-- auto-summary:methods:OptionReflection -->

> **Summary.** Performs option reflection using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OptionReflection();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-issequencerplayerpause"></a>
### IsSequencerPlayerPause


<!-- auto-summary:methods:IsSequencerPlayerPause -->

> **Summary.** Reports whether sequencer player pause is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool IsSequencerPlayerPause() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initmonoclewidget"></a>
### InitMonocleWidget


<!-- auto-summary:methods:InitMonocleWidget -->

> **Summary.** Initializes monocle widget data.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool InitMonocleWidget(const int32 ItemId);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemId` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initializesupporterlifebar"></a>
### InitializeSupporterLifeBar


<!-- auto-summary:methods:InitializeSupporterLifeBar -->

> **Summary.** Initializes supporter life bar data.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool InitializeSupporterLifeBar(const int32 Index, const FText& Name, const float MaxLife, const int32 JobIcon);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| `Name` | Input | `const FText&` | — |
| `MaxLife` | Input | `const float` | — |
| `JobIcon` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initializelifebar"></a>
### InitializeLifeBar


<!-- auto-summary:methods:InitializeLifeBar -->

> **Summary.** Initializes life bar data.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool InitializeLifeBar(const float MaxLife);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MaxLife` | Input | `const float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-forcecloseringmenu"></a>
### ForceCloseRingMenu


<!-- auto-summary:methods:ForceCloseRingMenu -->

> **Summary.** Performs force close ring menu using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool ForceCloseRingMenu();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-displayringmenu"></a>
### DisplayRingMenu


<!-- auto-summary:methods:DisplayRingMenu -->

> **Summary.** Performs display ring menu using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool DisplayRingMenu(const bool bIsDisplay);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bIsDisplay` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-closemonoclewidget"></a>
### CloseMonocleWidget


<!-- auto-summary:methods:CloseMonocleWidget -->

> **Summary.** Performs close monocle widget using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool CloseMonocleWidget();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
