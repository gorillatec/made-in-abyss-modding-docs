# UMIAQuestControl

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAQuestControl">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAQuestControl : public UObject
```

## Inheritance and interfaces

- `UObject` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [UpdateQuestTabInfo](#fn-updatequesttabinfo) | callable |
| [OrderQuest](#fn-orderquest) | callable |
| [ListDecideFunc](#fn-listdecidefunc) | callable |
| [LiquidateQuest](#fn-liquidatequest) | callable |
| [IsReleasedQuest](#fn-isreleasedquest) | pure |
| [IsQuestTearmsTarget](#fn-isquesttearmstarget) | pure |
| [IsNewDisplay](#fn-isnewdisplay) | pure |
| [Initialize](#fn-initialize) | callable |
| [GetQuestTarget](#fn-getquesttarget) | pure |
| [GetQuestListState](#fn-getquestliststate) | callable |
| [GetQuestListInfo](#fn-getquestlistinfo) | callable |
| [GetExplorerInfo](#fn-getexplorerinfo) | pure |
| [CreateQuestTabInfo](#fn-createquesttabinfo) | callable |
| [CreateAcceptQuestList](#fn-createacceptquestlist) | callable |
| [CancelQuest](#fn-cancelquest) | callable |

<a id="fn-updatequesttabinfo"></a>
### UpdateQuestTabInfo

Header line 29 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void UpdateQuestTabInfo(UPARAM(Ref) FSimpleTabInfo& Tab, const bool bUpdate, const EQuestTabKind Kind);
```

**Target:** a live `UMIAQuestControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tab` | Input reference (UPARAM Ref) | `FSimpleTabInfo&` | [FSimpleTabInfo](SimpleTabInfo.md) |
| `bUpdate` | Input | `const bool` | — |
| `Kind` | Input | `const EQuestTabKind` | [EQuestTabKind](EQuestTabKind.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-orderquest"></a>
### OrderQuest

Header line 32 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool OrderQuest(const int32 ID);
```

**Target:** a live `UMIAQuestControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-listdecidefunc"></a>
### ListDecideFunc

Header line 35 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void ListDecideFunc(const int32 ID, ECUHDecideKind& DecideKind);
```

**Target:** a live `UMIAQuestControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `DecideKind` | Output reference | `ECUHDecideKind&` | [ECUHDecideKind](ECUHDecideKind.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-liquidatequest"></a>
### LiquidateQuest

Header line 38 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void LiquidateQuest(const int32 ID, const bool bSubtraction);
```

**Target:** a live `UMIAQuestControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `bSubtraction` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isreleasedquest"></a>
### IsReleasedQuest

Header line 41 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsReleasedQuest(const int32 ID) const;
```

**Target:** a live `UMIAQuestControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isquesttearmstarget"></a>
### IsQuestTearmsTarget

Header line 44 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsQuestTearmsTarget(const int32 ID) const;
```

**Target:** a live `UMIAQuestControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isnewdisplay"></a>
### IsNewDisplay

Header line 47 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsNewDisplay(const int32 ID) const;
```

**Target:** a live `UMIAQuestControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initialize"></a>
### Initialize

Header line 50 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void Initialize(UMIACharacterStatus* InStatus, UObject* InBackPack, const bool bInIsAbyss, const bool bInIsUnion);
```

**Target:** a live `UMIAQuestControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InStatus` | Input | `UMIACharacterStatus*` | [UMIACharacterStatus](MIACharacterStatus.md) |
| `InBackPack` | Input | `UObject*` | — |
| `bInIsAbyss` | Input | `const bool` | — |
| `bInIsUnion` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getquesttarget"></a>
### GetQuestTarget

Header line 53 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
TArray<FMIADrawTargetInfo> GetQuestTarget(const int32 ID) const;
```

**Target:** a live `UMIAQuestControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `TArray<FMIADrawTargetInfo>` | [FMIADrawTargetInfo](MIADrawTargetInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getquestliststate"></a>
### GetQuestListState

Header line 56 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void GetQuestListState(const int32 ID, bool& bNewed, ECUHInfoIcon& Icon);
```

**Target:** a live `UMIAQuestControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `bNewed` | Output reference | `bool&` | — |
| `Icon` | Output reference | `ECUHInfoIcon&` | [ECUHInfoIcon](ECUHInfoIcon.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getquestlistinfo"></a>
### GetQuestListInfo

Header line 59 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void GetQuestListInfo(const int32 ID, EQuestKindIcon& IcKind, bool& bCleared);
```

**Target:** a live `UMIAQuestControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `IcKind` | Output reference | `EQuestKindIcon&` | [EQuestKindIcon](EQuestKindIcon.md) |
| `bCleared` | Output reference | `bool&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getexplorerinfo"></a>
### GetExplorerInfo

Header line 62 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
void GetExplorerInfo(int32& Lv, int32& Exp, EWhistleRank& Whistle);
```

**Target:** a live `UMIAQuestControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Lv` | Output reference | `int32&` | — |
| `Exp` | Output reference | `int32&` | — |
| `Whistle` | Output reference | `EWhistleRank&` | [EWhistleRank](EWhistleRank.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-createquesttabinfo"></a>
### CreateQuestTabInfo

Header line 65 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void CreateQuestTabInfo(const EQuestTabKind Kind, UObject* Owner, const int32 InPageSize, const int32 AttentionId, FSimpleTabInfo& TabInfo, bool& bChangeIndex);
```

**Target:** a live `UMIAQuestControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const EQuestTabKind` | [EQuestTabKind](EQuestTabKind.md) |
| `Owner` | Input | `UObject*` | — |
| `InPageSize` | Input | `const int32` | — |
| `AttentionId` | Input | `const int32` | — |
| `TabInfo` | Output reference | `FSimpleTabInfo&` | [FSimpleTabInfo](SimpleTabInfo.md) |
| `bChangeIndex` | Output reference | `bool&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-createacceptquestlist"></a>
### CreateAcceptQuestList

Header line 68 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
FSimpleTabInfo CreateAcceptQuestList(UObject* Owner, const int32 InPageSize, const int32 InListIndex);
```

**Target:** a live `UMIAQuestControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Owner` | Input | `UObject*` | — |
| `InPageSize` | Input | `const int32` | — |
| `InListIndex` | Input | `const int32` | — |
| Return value | Output | `FSimpleTabInfo` | [FSimpleTabInfo](SimpleTabInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-cancelquest"></a>
### CancelQuest

Header line 71 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool CancelQuest(const int32 ID);
```

**Target:** a live `UMIAQuestControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### QuestReleaseFlags

Header line 20 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> QuestReleaseFlags;
```

### QuestDisplayFlags

Header line 23 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> QuestDisplayFlags;
```
