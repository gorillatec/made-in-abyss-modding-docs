# UMIASkillControl

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASkillControl">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIASkillControl : public UObject
```

## Inheritance and interfaces

- `UObject` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [IsReleasedSkill](#fn-isreleasedskill) | pure |
| [Initialize](#fn-initialize) | callable |
| [GetSkillState](#fn-getskillstate) | callable |
| [GetSkillManagerInfo](#fn-getskillmanagerinfo) | pure |
| [GetBackpackId](#fn-getbackpackid) | pure |
| [CanReleaseSkill](#fn-canreleaseskill) | pure |
| [AcquireSkill](#fn-acquireskill) | callable |

<a id="fn-isreleasedskill"></a>
### IsReleasedSkill

Header line 21 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsReleasedSkill(const int32 ID) const;
```

**Target:** a live `UMIASkillControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initialize"></a>
### Initialize

Header line 24 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void Initialize(UMIACharacterStatus* InStatus, const bool bInIsAbyss);
```

**Target:** a live `UMIASkillControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InStatus` | Input | `UMIACharacterStatus*` | [UMIACharacterStatus](MIACharacterStatus.md) |
| `bInIsAbyss` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getskillstate"></a>
### GetSkillState

Header line 27 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void GetSkillState(const int32 ID, int32& TabIdx, ESkillPlateState& State);
```

**Target:** a live `UMIASkillControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `TabIdx` | Output reference | `int32&` | — |
| `State` | Output reference | `ESkillPlateState&` | [ESkillPlateState](ESkillPlateState.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getskillmanagerinfo"></a>
### GetSkillManagerInfo

Header line 30 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
void GetSkillManagerInfo(int32& NowPt, int32& RelNum) const;
```

**Target:** a live `UMIASkillControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `NowPt` | Output reference | `int32&` | — |
| `RelNum` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getbackpackid"></a>
### GetBackpackId

Header line 33 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetBackpackId() const;
```

**Target:** a live `UMIASkillControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canreleaseskill"></a>
### CanReleaseSkill

Header line 36 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool CanReleaseSkill(const int32 ID) const;
```

**Target:** a live `UMIASkillControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-acquireskill"></a>
### AcquireSkill

Header line 39 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
ESkillEffectKind AcquireSkill(const int32 ID);
```

**Target:** a live `UMIASkillControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `ESkillEffectKind` | [ESkillEffectKind](ESkillEffectKind.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### CanReleasedFlags

Header line 15 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> CanReleasedFlags;
```
