# FMIACharacterAppearance

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIACharacterAppearance">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIACharacterAppearance
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Gender

Header line 10 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EGender Gender;
```

Connected types: [EGender](EGender.md).

### Hair

Header line 13 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Hair;
```

### Face

Header line 16 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Face;
```

### HairColor

Header line 19 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 HairColor;
```

### SkinColor

Header line 22 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 SkinColor;
```

### RightEyeColor

Header line 25 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 RightEyeColor;
```

### LeftEyeColor

Header line 28 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 LeftEyeColor;
```

### Inner

Header line 31 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Inner;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIACaptureCharacter](MIACaptureCharacter.md) | Input | [InitGenericChara / InAppearance](MIACaptureCharacter.md#fn-initgenericchara) |
| [AMIACaptureCharacter](MIACaptureCharacter.md) | Input | [LoadCharacter / InAppearance](MIACaptureCharacter.md#fn-loadcharacter) |
| [AMIACaptureCharacter](MIACaptureCharacter.md) | Input | [RequestGenericChara / InAppearance](MIACaptureCharacter.md#fn-requestgenericchara) |
| [AMIACaptureCharacter](MIACaptureCharacter.md) | Input | [SetGeneratedInfo / InAppearance](MIACaptureCharacter.md#fn-setgeneratedinfo) |
| [AMIACaptureCharacter](MIACaptureCharacter.md) | Input | [SetRequestInfo / InAppearance](MIACaptureCharacter.md#fn-setrequestinfo) |
| [AMIACaptureCharacter](MIACaptureCharacter.md) | property | `GeneratedAppearance` |
| [AMIACaptureCharacter](MIACaptureCharacter.md) | property | `ReqAppearance` |
| [FMIACharacterAttribute](MIACharacterAttribute.md) | property | `Appearance` |
| [FMIAModularCharaInfo](MIAModularCharaInfo.md) | property | `Appearance` |
| [UMIAAsyncLoadModularCharacter](MIAAsyncLoadModularCharacter.md) | Input | [AsyncChangePartsMesh / Appearance](MIAAsyncLoadModularCharacter.md#fn-asyncchangepartsmesh) |
| [UMIACaptureCharaWidget](MIACaptureCharaWidget.md) | Input | [SetGenericCharaCapture / InAppearance](MIACaptureCharaWidget.md#fn-setgenericcharacapture) |
| [UMIAModularCharacterComponent](MIAModularCharacterComponent.md) | Input | [BP_SyncChangePartsMesh / Appearance](MIAModularCharacterComponent.md#fn-bp_syncchangepartsmesh) |
| [UMIAModularCharacterComponent](MIAModularCharacterComponent.md) | property | `DefaultAppearance` |
| [UMIAStatusFunctionLibrary](MIAStatusFunctionLibrary.md) | Input | [EqualEqual_CharacterAppearance / A](MIAStatusFunctionLibrary.md#fn-equalequal_characterappearance) |
| [UMIAStatusFunctionLibrary](MIAStatusFunctionLibrary.md) | Input | [EqualEqual_CharacterAppearance / B](MIAStatusFunctionLibrary.md#fn-equalequal_characterappearance) |
| [UMIAStatusFunctionLibrary](MIAStatusFunctionLibrary.md) | Input | [GetAppearanceValue / Appearance](MIAStatusFunctionLibrary.md#fn-getappearancevalue) |
| [UMIAStatusFunctionLibrary](MIAStatusFunctionLibrary.md) | Input | [NotEqual_CharacterAppearance / A](MIAStatusFunctionLibrary.md#fn-notequal_characterappearance) |
| [UMIAStatusFunctionLibrary](MIAStatusFunctionLibrary.md) | Input | [NotEqual_CharacterAppearance / B](MIAStatusFunctionLibrary.md#fn-notequal_characterappearance) |
| [UMIAStatusFunctionLibrary](MIAStatusFunctionLibrary.md) | Input reference (UPARAM Ref) | [SetAppearanceValue / Appearance](MIAStatusFunctionLibrary.md#fn-setappearancevalue) |
| [UModularCharaSettingFunctionLibrary](ModularCharaSettingFunctionLibrary.md) | Input | [GetAppearanceStructString / Appearance](ModularCharaSettingFunctionLibrary.md#fn-getappearancestructstring) |
