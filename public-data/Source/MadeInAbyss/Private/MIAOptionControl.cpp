#include "MIAOptionControl.h"
#include "MIAGameInstance.h"
#include "MIAUIFunctionLibrary.h"
#include "Kismet/KismetSystemLibrary.h"
#include "Internationalization/Internationalization.h"
#include "LibUtilities.h"

UMIAOptionControl::UMIAOptionControl() {
    this->bCallTitle = false;
}

void UMIAOptionControl::UpdateOptionValue(const EOptionItem Item, const int32 Value) {
    SetOptionValue(WorkingOption, Item, Value);
    if (auto* Game = UMIAGameInstance::GetGameInstance()) SetOptionValue(Game->Option, Item, Value);
}

void UMIAOptionControl::UpdateDisplayLanguage(const int32 Value) {
    static const TCHAR* const Cultures[] = { TEXT("en"), TEXT("ja"), TEXT("zh-Hant"), TEXT("zh-Hans") };
    const uint8 LanguageIndex = static_cast<uint8>(Value);
    if (LanguageIndex >= 4) return;
    FInternationalization::Get().SetCurrentCulture(Cultures[LanguageIndex]);
    if (auto* Instance = UMIAGameInstance::GetGameInstance()) Instance->ChangeDisplayLanguage();
}

void UMIAOptionControl::SetOptionValue(FMIAOption& Option, const EOptionItem Item, const int32 Value) {
    switch (Item) {
    case EOptionItem::OI_GammaValue: Option.GammaValue = static_cast<uint8>(Value); break;
    case EOptionItem::OI_DisplayLanguage: Option.DisplayLanguage = static_cast<uint8>(Value); break;
    case EOptionItem::OI_VoiceLanguage: Option.VoiceLanguage = static_cast<uint8>(Value); break;
    case EOptionItem::OI_ConfirmEventSkip: Option.ConfirmEventSkip = Value != 0; break;
    case EOptionItem::OI_MessageSpeed: Option.MessageSpeed = static_cast<uint8>(Value); break;
    case EOptionItem::OI_CameraYAxisInverted: Option.CameraYAxisInverted = Value != 0; break;
    case EOptionItem::OI_CameraXAxisInverted: Option.CameraXAxisInverted = Value != 0; break;
    case EOptionItem::OI_CameraYAxisSensitivity: Option.CameraYAxisSensitivity = static_cast<uint8>(Value); break;
    case EOptionItem::OI_CameraXAxisSensitivity: Option.CameraXAxisSensitivity = static_cast<uint8>(Value); break;
    case EOptionItem::OI_Vibration: Option.Vibration = Value != 0; break;
    case EOptionItem::OI_MasterVolume: Option.MasterVolume = static_cast<uint8>(Value); break;
    case EOptionItem::OI_BgmVolume: Option.BgmVolume = static_cast<uint8>(Value); break;
    case EOptionItem::OI_VoiceVolume: Option.VoiceVolume = static_cast<uint8>(Value); break;
    case EOptionItem::OI_SeVolume: Option.SeVolume = static_cast<uint8>(Value); break;
    case EOptionItem::OI_EnvironmentVolume: Option.EnvironmentVolume = static_cast<uint8>(Value); break;
    case EOptionItem::OI_ScreenMode: Option.ScreenMode = static_cast<uint8>(Value); break;
    case EOptionItem::OI_Resolution: if (ResolutionValues.IsValidIndex(Value)) Option.Resolution = ResolutionValues[Value]; break;
    case EOptionItem::OI_VerticalSync: Option.VerticalSync = static_cast<uint8>(Value); break;
    case EOptionItem::OI_ViewDistanceQuality: Option.ViewDistanceQuality = static_cast<uint8>(Value); break;
    case EOptionItem::OI_AntiAliasingQuality: Option.AntiAliasingQuality = static_cast<uint8>(Value); break;
    case EOptionItem::OI_PostProcessingQuality: Option.PostProcessingQuality = static_cast<uint8>(Value); break;
    case EOptionItem::OI_ShadowQuality: Option.ShadowQuality = static_cast<uint8>(Value); break;
    case EOptionItem::OI_TextureQuality: Option.TextureQuality = static_cast<uint8>(Value); break;
    case EOptionItem::OI_VisualEffectQuality: Option.VisualEffectQuality = static_cast<uint8>(Value); break;
    case EOptionItem::OI_FoliageQuality: Option.FoliageQuality = static_cast<uint8>(Value); break;
    case EOptionItem::OI_MouseSensitivity: Option.MouseSensitivity = static_cast<uint8>(Value); break;
    case EOptionItem::OI_HelpGuide: Option.HelpGuide = static_cast<uint8>(Value); break;
    case EOptionItem::OI_ShadingQuality: Option.ShadingQuality = static_cast<uint8>(Value); break;
    case EOptionItem::OI_MiniMapFixed: Option.MiniMapFixed = Value != 0; break;
    default: break;
    }
}

void UMIAOptionControl::ReturnOptionsToDefalut(FMIAOption& Option, const int32 Index) {
    const FMIAOption Defaults;
    if (Index < 0 || Index > 3) Option = Defaults;
    else for (const auto I : GetOptionCategoryItems(EOptionCategory(Index))) SetOptionValue(Option, I, GetOptionValue(Defaults,I));
}

void UMIAOptionControl::Initialize(const bool bInCallTitle) {
    bCallTitle = bInCallTitle;
    if (auto* Game = UMIAGameInstance::GetGameInstance()) {
        WorkingOption = Game->Option;
        WorkingMapping = Game->InputMapping;
    }
    DisplayLanguages = {0,1};
    DisplayLanguages.AddUnique(WorkingOption.DisplayLanguage);
    ResolutionValues.Reset();
    ResolutionTexts.Reset();
    TArray<FIntPoint> Sizes;
    UKismetSystemLibrary::GetSupportedFullscreenResolutions(Sizes);
    if (WorkingOption.Resolution.X > 0) Sizes.AddUnique(FIntPoint(int32(WorkingOption.Resolution.X),int32(WorkingOption.Resolution.Y)));
    for (const auto& Size : Sizes) {
        ResolutionValues.Add(FVector2D(Size.X,Size.Y));
        ResolutionTexts.Add(FString::Printf(TEXT("%d x %d"),Size.X,Size.Y));
    }
}

void UMIAOptionControl::GetResolutionPlateInfo(const FMIAOption& Option, EOptionPlateKind& Kind, TArray<FString>& Texts, int32& Value) {
    Kind = EOptionPlateKind::OPK_Resolution;
    Texts = ResolutionTexts;
    Value = GetOptionValue(Option, EOptionItem::OI_Resolution);
}

EOptionPlateKind UMIAOptionControl::GetPlateKindFromItem(const EOptionItem Item) const {
    switch (Item) {
    case EOptionItem::OI_GammaValue:
    case EOptionItem::OI_CameraYAxisSensitivity:
    case EOptionItem::OI_CameraXAxisSensitivity:
    case EOptionItem::OI_MasterVolume:
    case EOptionItem::OI_BgmVolume:
    case EOptionItem::OI_VoiceVolume:
    case EOptionItem::OI_SeVolume:
    case EOptionItem::OI_EnvironmentVolume:
    case EOptionItem::OI_MouseSensitivity:
        return EOptionPlateKind::OPK_Gauge;
    case EOptionItem::OI_DisplayLanguage:
        return EOptionPlateKind::OPK_DisplayLanguage;
    case EOptionItem::OI_VoiceLanguage:
        return EOptionPlateKind::OPK_VoiceLanguage;
    case EOptionItem::OI_MessageSpeed:
        return EOptionPlateKind::OPK_MessageSpeed;
    case EOptionItem::OI_ScreenMode:
        return EOptionPlateKind::OPK_ScreenMode;
    case EOptionItem::OI_Resolution:
        return EOptionPlateKind::OPK_Resolution;
    case EOptionItem::OI_ViewDistanceQuality:
    case EOptionItem::OI_AntiAliasingQuality:
    case EOptionItem::OI_PostProcessingQuality:
    case EOptionItem::OI_ShadowQuality:
    case EOptionItem::OI_TextureQuality:
    case EOptionItem::OI_VisualEffectQuality:
    case EOptionItem::OI_FoliageQuality:
    case EOptionItem::OI_ShadingQuality:
        return EOptionPlateKind::OPK_Quality;
    case EOptionItem::OI_HelpGuide:
        return EOptionPlateKind::OPK_HelpGuide;
    case EOptionItem::OI_KC_Move_Up:
    case EOptionItem::OI_KC_Move_Down:
    case EOptionItem::OI_KC_Move_Left:
    case EOptionItem::OI_KC_Move_Right:
    case EOptionItem::OI_KC_LookUp_Up:
    case EOptionItem::OI_KC_LookUp_Down:
    case EOptionItem::OI_KC_Turn_Left:
    case EOptionItem::OI_KC_Turn_Right:
    case EOptionItem::OI_KC_Menu:
    case EOptionItem::OI_KC_SystemMenu:
    case EOptionItem::OI_KC_Collect:
    case EOptionItem::OI_KC_Squat:
    case EOptionItem::OI_KC_Jump:
    case EOptionItem::OI_KC_Dash_Avoidance:
    case EOptionItem::OI_KC_ItemMenu:
    case EOptionItem::OI_KC_UseOtherItem:
    case EOptionItem::OI_KC_UseAttackItem:
    case EOptionItem::OI_KC_Hold:
    case EOptionItem::OI_KC_ChangeBulletUp:
    case EOptionItem::OI_KC_ChangeBulletDown:
    case EOptionItem::OI_KC_StoneLantern:
    case EOptionItem::OI_KC_PutAway:
        return EOptionPlateKind::OPK_KeyConfig;
    default: return EOptionPlateKind::OPK_Switch;
    }
}

void UMIAOptionControl::GetPlateInfoFromItem(const FMIAOption& Option, const EOptionItem Item, EOptionPlateKind& Kind, int32& Value, int32& Step) {
    Kind = GetPlateKindFromItem(Item);
    Value = GetOptionValue(Option, Item);
    Step = 1;
}

int32 UMIAOptionControl::GetOptionValue(const FMIAOption& Option, const EOptionItem Item) const {
    switch (Item) {
    case EOptionItem::OI_GammaValue: return Option.GammaValue;
    case EOptionItem::OI_DisplayLanguage: return Option.DisplayLanguage;
    case EOptionItem::OI_VoiceLanguage: return Option.VoiceLanguage;
    case EOptionItem::OI_ConfirmEventSkip: return Option.ConfirmEventSkip;
    case EOptionItem::OI_MessageSpeed: return Option.MessageSpeed;
    case EOptionItem::OI_CameraYAxisInverted: return Option.CameraYAxisInverted;
    case EOptionItem::OI_CameraXAxisInverted: return Option.CameraXAxisInverted;
    case EOptionItem::OI_CameraYAxisSensitivity: return Option.CameraYAxisSensitivity;
    case EOptionItem::OI_CameraXAxisSensitivity: return Option.CameraXAxisSensitivity;
    case EOptionItem::OI_Vibration: return Option.Vibration;
    case EOptionItem::OI_MasterVolume: return Option.MasterVolume;
    case EOptionItem::OI_BgmVolume: return Option.BgmVolume;
    case EOptionItem::OI_VoiceVolume: return Option.VoiceVolume;
    case EOptionItem::OI_SeVolume: return Option.SeVolume;
    case EOptionItem::OI_EnvironmentVolume: return Option.EnvironmentVolume;
    case EOptionItem::OI_ScreenMode: return Option.ScreenMode;
    case EOptionItem::OI_Resolution: return FMath::Max(0, ResolutionValues.IndexOfByKey(Option.Resolution));
    case EOptionItem::OI_VerticalSync: return Option.VerticalSync;
    case EOptionItem::OI_ViewDistanceQuality: return Option.ViewDistanceQuality;
    case EOptionItem::OI_AntiAliasingQuality: return Option.AntiAliasingQuality;
    case EOptionItem::OI_PostProcessingQuality: return Option.PostProcessingQuality;
    case EOptionItem::OI_ShadowQuality: return Option.ShadowQuality;
    case EOptionItem::OI_TextureQuality: return Option.TextureQuality;
    case EOptionItem::OI_VisualEffectQuality: return Option.VisualEffectQuality;
    case EOptionItem::OI_FoliageQuality: return Option.FoliageQuality;
    case EOptionItem::OI_MouseSensitivity: return Option.MouseSensitivity;
    case EOptionItem::OI_HelpGuide: return Option.HelpGuide;
    case EOptionItem::OI_ShadingQuality: return Option.ShadingQuality;
    case EOptionItem::OI_MiniMapFixed: return Option.MiniMapFixed;
    default: return 0;
    }
}

EOptionItem UMIAOptionControl::GetOptionItem(const EOptionCategory Category, const int32 Index) const {
    const auto Items = GetOptionCategoryItems(Category);
    return Items.IsValidIndex(Index) ? Items[Index] : EOptionItem::OI_GammaValue;
}

TArray<EOptionItem> UMIAOptionControl::GetOptionCategoryItems(const EOptionCategory Category) const {
    TArray<EOptionItem> Result;
    for (int32 I=0; I<=int32(EOptionItem::OI_MiniMapFixed); ++I) {
        const auto Group = I <= 4 || I == 50 ? EOptionCategory::OC_Game : (I <= 9 || I >= 28) ? EOptionCategory::OC_Operation :
            I <= 14 ? EOptionCategory::OC_Sound : EOptionCategory::OC_PC;
        if (Group == Category && (I != 1 || bCallTitle)) Result.Add(EOptionItem(I));
    }
    return Result;
}

void UMIAOptionControl::GetKeyConfigPlateInfo(const EOptionItem Item, int32& PadIconId, int32& KeyIconId) {
    PadIconId = KeyIconId = INDEX_NONE;
    const auto Key = MappedKey(WorkingMapping,Item);
    if (!Key.IsValid()) return;
    const int32 Button = int32(Item) - int32(EOptionItem::OI_KC_Move_Up);
    if (Key.IsGamepadKey()) PadIconId = Button;
    else KeyIconId = UMIAUIFunctionLibrary::ConvDefaultKeyboardId(Button,true);
}

void UMIAOptionControl::GetDisplayLanguagePlateInfo(const FMIAOption& Option, EOptionPlateKind& Kind, TArray<int32>& Langs, int32& Value) {
    Kind = EOptionPlateKind::OPK_DisplayLanguage;
    Langs = DisplayLanguages;
    Value = GetOptionValue(Option, EOptionItem::OI_DisplayLanguage);
}

bool UMIAOptionControl::DecideOptionValue(const EOptionItem Item) {
    return false;
}

void UMIAOptionControl::ClosedReflect(const FMIAOption& Option) {
    WorkingOption = Option;
    if (auto* Game = UMIAGameInstance::GetGameInstance()) {
        Game->Option = Option;
        Game->InputMapping = WorkingMapping;
    }
}

bool UMIAOptionControl::CheckOptionValue(const FMIAOption& LOption, const FMIAOption& ROption, const EOptionItem Item) const {
    switch (Item) {
    case EOptionItem::OI_GammaValue: return LOption.GammaValue != ROption.GammaValue;
    case EOptionItem::OI_DisplayLanguage: return LOption.DisplayLanguage != ROption.DisplayLanguage;
    case EOptionItem::OI_VoiceLanguage: return LOption.VoiceLanguage != ROption.VoiceLanguage;
    case EOptionItem::OI_ConfirmEventSkip: return LOption.ConfirmEventSkip != ROption.ConfirmEventSkip;
    case EOptionItem::OI_MessageSpeed: return LOption.MessageSpeed != ROption.MessageSpeed;
    case EOptionItem::OI_CameraYAxisInverted: return LOption.CameraYAxisInverted != ROption.CameraYAxisInverted;
    case EOptionItem::OI_CameraXAxisInverted: return LOption.CameraXAxisInverted != ROption.CameraXAxisInverted;
    case EOptionItem::OI_CameraYAxisSensitivity: return LOption.CameraYAxisSensitivity != ROption.CameraYAxisSensitivity;
    case EOptionItem::OI_CameraXAxisSensitivity: return LOption.CameraXAxisSensitivity != ROption.CameraXAxisSensitivity;
    case EOptionItem::OI_Vibration: return LOption.Vibration != ROption.Vibration;
    case EOptionItem::OI_MasterVolume: return LOption.MasterVolume != ROption.MasterVolume;
    case EOptionItem::OI_BgmVolume: return LOption.BgmVolume != ROption.BgmVolume;
    case EOptionItem::OI_VoiceVolume: return LOption.VoiceVolume != ROption.VoiceVolume;
    case EOptionItem::OI_SeVolume: return LOption.SeVolume != ROption.SeVolume;
    case EOptionItem::OI_EnvironmentVolume: return LOption.EnvironmentVolume != ROption.EnvironmentVolume;
    case EOptionItem::OI_ScreenMode: return LOption.ScreenMode != ROption.ScreenMode;
    case EOptionItem::OI_Resolution: return LOption.Resolution != ROption.Resolution;
    case EOptionItem::OI_VerticalSync: return LOption.VerticalSync != ROption.VerticalSync;
    case EOptionItem::OI_ViewDistanceQuality: return LOption.ViewDistanceQuality != ROption.ViewDistanceQuality;
    case EOptionItem::OI_AntiAliasingQuality: return LOption.AntiAliasingQuality != ROption.AntiAliasingQuality;
    case EOptionItem::OI_PostProcessingQuality: return LOption.PostProcessingQuality != ROption.PostProcessingQuality;
    case EOptionItem::OI_ShadowQuality: return LOption.ShadowQuality != ROption.ShadowQuality;
    case EOptionItem::OI_TextureQuality: return LOption.TextureQuality != ROption.TextureQuality;
    case EOptionItem::OI_VisualEffectQuality: return LOption.VisualEffectQuality != ROption.VisualEffectQuality;
    case EOptionItem::OI_FoliageQuality: return LOption.FoliageQuality != ROption.FoliageQuality;
    case EOptionItem::OI_MouseSensitivity: return LOption.MouseSensitivity != ROption.MouseSensitivity;
    case EOptionItem::OI_HelpGuide: return LOption.HelpGuide != ROption.HelpGuide;
    case EOptionItem::OI_ShadingQuality: return LOption.ShadingQuality != ROption.ShadingQuality;
    case EOptionItem::OI_MiniMapFixed: return LOption.MiniMapFixed != ROption.MiniMapFixed;
    default: return false;
    }
}

bool UMIAOptionControl::CheckKeyConfigValue(FMIAInputMapping InputMapping, const EOptionItem Item) const {
    return MappedKey(InputMapping, Item) != MappedKey(WorkingMapping, Item);
}

bool UMIAOptionControl::ChangeKeyConfig(const EOptionItem Item, const FKey InKey) {
    const int32 Index = int32(Item) - int32(EOptionItem::OI_KC_Move_Up);
    if (Index < 0 || Index >= 22 || !InKey.IsValid()) return false;
    if (Index < 8) {
        if (!WorkingMapping.AxisMappings.IsValidIndex(Index)) return false;
        WorkingMapping.AxisMappings[Index].Key = InKey;
    } else {
        if (!WorkingMapping.ActionMappings.IsValidIndex(Index-8)) return false;
        WorkingMapping.ActionMappings[Index-8].Key = InKey;
    }
    return true;
}

bool UMIAOptionControl::CanChangeKeyConfig(const EOptionItem Item, const bool bGamePad) const {
    return ULibUtilities::IsPCPlatform() || bGamePad;
}

FKey UMIAOptionControl::MappedKey(const FMIAInputMapping& Map, EOptionItem Entry) const {
    const int32 Index = int32(Entry) - int32(EOptionItem::OI_KC_Move_Up);
    if (Index < 0 || Index >= 22) return FKey();
    if (Index < 8) return Map.AxisMappings.IsValidIndex(Index) ? Map.AxisMappings[Index].Key : FKey();
    return Map.ActionMappings.IsValidIndex(Index-8) ? Map.ActionMappings[Index-8].Key : FKey();
}
