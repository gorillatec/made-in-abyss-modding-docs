# FMIAOption

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups option fields including anti aliasing quality, background music volume into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAOption">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIAOption
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### GammaValue


<!-- auto-summary:fields:GammaValue -->

> **Summary.** Numeric value for gamma value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 GammaValue;
```

### DisplayLanguage


<!-- auto-summary:fields:DisplayLanguage -->

> **Summary.** Numeric value for display language.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 DisplayLanguage;
```

### VoiceLanguage


<!-- auto-summary:fields:VoiceLanguage -->

> **Summary.** Numeric value for voice language.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 VoiceLanguage;
```

### ConfirmEventSkip


<!-- auto-summary:fields:ConfirmEventSkip -->

> **Summary.** Boolean value for confirm event skip.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool ConfirmEventSkip;
```

### MessageSpeed


<!-- auto-summary:fields:MessageSpeed -->

> **Summary.** Rate or multiplier for message speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 MessageSpeed;
```

### ShowCompass


<!-- auto-summary:fields:ShowCompass -->

> **Summary.** Boolean value for show compass.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool ShowCompass;
```

### ShowLog


<!-- auto-summary:fields:ShowLog -->

> **Summary.** Boolean value for show log.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool ShowLog;
```

### Difficulty


<!-- auto-summary:fields:Difficulty -->

> **Summary.** Boolean value for difficulty.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool Difficulty;
```

### MiniMapFixed


<!-- auto-summary:fields:MiniMapFixed -->

> **Summary.** Boolean value for mini map fixed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool MiniMapFixed;
```

### CameraYAxisInverted


<!-- auto-summary:fields:CameraYAxisInverted -->

> **Summary.** Boolean value for camera y axis inverted.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool CameraYAxisInverted;
```

### CameraXAxisInverted


<!-- auto-summary:fields:CameraXAxisInverted -->

> **Summary.** Boolean value for camera x axis inverted.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool CameraXAxisInverted;
```

### CameraYAxisSensitivity


<!-- auto-summary:fields:CameraYAxisSensitivity -->

> **Summary.** Numeric value for camera y axis sensitivity.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 CameraYAxisSensitivity;
```

### CameraXAxisSensitivity


<!-- auto-summary:fields:CameraXAxisSensitivity -->

> **Summary.** Numeric value for camera x axis sensitivity.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 CameraXAxisSensitivity;
```

### Vibration


<!-- auto-summary:fields:Vibration -->

> **Summary.** Boolean value for vibration.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool Vibration;
```

### MasterVolume


<!-- auto-summary:fields:MasterVolume -->

> **Summary.** Numeric value for master volume.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 MasterVolume;
```

### BgmVolume


<!-- auto-summary:fields:BgmVolume -->

> **Summary.** Numeric value for background music volume.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 BgmVolume;
```

### VoiceVolume


<!-- auto-summary:fields:VoiceVolume -->

> **Summary.** Numeric value for voice volume.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 VoiceVolume;
```

### SeVolume


<!-- auto-summary:fields:SeVolume -->

> **Summary.** Numeric value for se volume.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 SeVolume;
```

### EnvironmentVolume


<!-- auto-summary:fields:EnvironmentVolume -->

> **Summary.** Numeric value for environment volume.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 EnvironmentVolume;
```

### ScreenMode


<!-- auto-summary:fields:ScreenMode -->

> **Summary.** Numeric value for screen mode.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 ScreenMode;
```

### Resolution


<!-- auto-summary:fields:Resolution -->

> **Summary.** Vector value for resolution.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector2D Resolution;
```

### VerticalSync


<!-- auto-summary:fields:VerticalSync -->

> **Summary.** Numeric value for vertical sync.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 VerticalSync;
```

### ViewDistanceQuality


<!-- auto-summary:fields:ViewDistanceQuality -->

> **Summary.** Numeric value for view distance quality.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 ViewDistanceQuality;
```

### AntiAliasingQuality


<!-- auto-summary:fields:AntiAliasingQuality -->

> **Summary.** Numeric value for anti aliasing quality.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 AntiAliasingQuality;
```

### PostProcessingQuality


<!-- auto-summary:fields:PostProcessingQuality -->

> **Summary.** Numeric value for post processing quality.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 PostProcessingQuality;
```

### ShadowQuality


<!-- auto-summary:fields:ShadowQuality -->

> **Summary.** Numeric value for shadow quality.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 ShadowQuality;
```

### TextureQuality


<!-- auto-summary:fields:TextureQuality -->

> **Summary.** Numeric value for texture quality.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 TextureQuality;
```

### VisualEffectQuality


<!-- auto-summary:fields:VisualEffectQuality -->

> **Summary.** Numeric value for visual effect quality.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 VisualEffectQuality;
```

### FoliageQuality


<!-- auto-summary:fields:FoliageQuality -->

> **Summary.** Numeric value for foliage quality.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 FoliageQuality;
```

### ShadingQuality


<!-- auto-summary:fields:ShadingQuality -->

> **Summary.** Numeric value for shading quality.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 ShadingQuality;
```

### MouseSensitivity


<!-- auto-summary:fields:MouseSensitivity -->

> **Summary.** Numeric value for mouse sensitivity.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 MouseSensitivity;
```

### HelpGuide


<!-- auto-summary:fields:HelpGuide -->

> **Summary.** Numeric value for help guide.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 HelpGuide;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGameInstance](MIAGameInstance.md) | property | `Option` |
| [UMIAOptionControl](MIAOptionControl.md) | Input | [CheckOptionValue / LOption](MIAOptionControl.md#fn-checkoptionvalue) |
| [UMIAOptionControl](MIAOptionControl.md) | Input | [CheckOptionValue / ROption](MIAOptionControl.md#fn-checkoptionvalue) |
| [UMIAOptionControl](MIAOptionControl.md) | Input | [ClosedReflect / Option](MIAOptionControl.md#fn-closedreflect) |
| [UMIAOptionControl](MIAOptionControl.md) | Input | [GetDisplayLanguagePlateInfo / Option](MIAOptionControl.md#fn-getdisplaylanguageplateinfo) |
| [UMIAOptionControl](MIAOptionControl.md) | Input | [GetOptionValue / Option](MIAOptionControl.md#fn-getoptionvalue) |
| [UMIAOptionControl](MIAOptionControl.md) | Input | [GetPlateInfoFromItem / Option](MIAOptionControl.md#fn-getplateinfofromitem) |
| [UMIAOptionControl](MIAOptionControl.md) | Input | [GetResolutionPlateInfo / Option](MIAOptionControl.md#fn-getresolutionplateinfo) |
| [UMIAOptionControl](MIAOptionControl.md) | Input reference (UPARAM Ref) | [ReturnOptionsToDefalut / Option](MIAOptionControl.md#fn-returnoptionstodefalut) |
| [UMIAOptionControl](MIAOptionControl.md) | Input reference (UPARAM Ref) | [SetOptionValue / Option](MIAOptionControl.md#fn-setoptionvalue) |
| [UMIAUIFunctionLibrary](MIAUIFunctionLibrary.md) | Input | [EqualEqual_Option / A](MIAUIFunctionLibrary.md#fn-equalequal_option) |
| [UMIAUIFunctionLibrary](MIAUIFunctionLibrary.md) | Input | [EqualEqual_Option / B](MIAUIFunctionLibrary.md#fn-equalequal_option) |
| [UMIAUIFunctionLibrary](MIAUIFunctionLibrary.md) | Input | [NotEqual_Option / A](MIAUIFunctionLibrary.md#fn-notequal_option) |
| [UMIAUIFunctionLibrary](MIAUIFunctionLibrary.md) | Input | [NotEqual_Option / B](MIAUIFunctionLibrary.md#fn-notequal_option) |
