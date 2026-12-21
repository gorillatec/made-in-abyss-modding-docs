#include "MIAUIFunctionLibrary.h"
#include "Engine/Texture2D.h"
#include "Kismet/GameplayStatics.h"
#include "Blueprint/UserWidget.h"
#include "SimpleTextTableRow.h"
#include "Engine/DataTable.h"
#include "MIAGameInstance.h"
#include "InputCoreTypes.h"
#include "Engine/Engine.h"
#include "Engine/World.h"
#include "MIAPlayerController.h"
#include "Blueprint/WidgetBlueprintLibrary.h"

UMIAUIFunctionLibrary::UMIAUIFunctionLibrary() {
}

void UMIAUIFunctionLibrary::ShowAllWidgets(const UObject* WorldContext, bool bShow) {
    UWorld* World = GEngine ? GEngine->GetWorldFromContextObject(WorldContext, EGetWorldErrorMode::LogAndReturnNull) : nullptr;
    if (!World) return;
    TArray<UUserWidget*> Widgets;
    UWidgetBlueprintLibrary::GetAllWidgetsOfClass(World, Widgets, UUserWidget::StaticClass(), true);
    const FMargin Offset = bShow ? FMargin(0.f) : FMargin(1920.f, 0.f, -1920.f, 0.f);
    for (auto* Widget : Widgets) if (Widget) Widget->SetPadding(Offset);
}

void UMIAUIFunctionLibrary::SetHUDOffsetDepth(const UObject* WorldContextObject, const int32 InDepth) {
    auto* Controller = Cast<AMIAPlayerController>(UGameplayStatics::GetPlayerController(WorldContextObject, 0));
    if (Controller) Controller->SetOffsetDepth(InDepth);
}

bool UMIAUIFunctionLibrary::NotEqual_Option(const FMIAOption& A, const FMIAOption& B) {
    return A.GammaValue != B.GammaValue ||
           A.DisplayLanguage != B.DisplayLanguage ||
           A.VoiceLanguage != B.VoiceLanguage ||
           A.ConfirmEventSkip != B.ConfirmEventSkip ||
           A.MessageSpeed != B.MessageSpeed ||
           A.ShowCompass != B.ShowCompass ||
           A.ShowLog != B.ShowLog ||
           A.Difficulty != B.Difficulty ||
           A.MiniMapFixed != B.MiniMapFixed ||
           A.CameraYAxisInverted != B.CameraYAxisInverted ||
           A.CameraXAxisInverted != B.CameraXAxisInverted ||
           A.CameraYAxisSensitivity != B.CameraYAxisSensitivity ||
           A.CameraXAxisSensitivity != B.CameraXAxisSensitivity ||
           A.Vibration != B.Vibration ||
           A.MasterVolume != B.MasterVolume ||
           A.BgmVolume != B.BgmVolume ||
           A.VoiceVolume != B.VoiceVolume ||
           A.SeVolume != B.SeVolume ||
           A.EnvironmentVolume != B.EnvironmentVolume ||
           A.ScreenMode != B.ScreenMode ||
           A.Resolution != B.Resolution ||
           A.VerticalSync != B.VerticalSync ||
           A.ViewDistanceQuality != B.ViewDistanceQuality ||
           A.AntiAliasingQuality != B.AntiAliasingQuality ||
           A.PostProcessingQuality != B.PostProcessingQuality ||
           A.ShadowQuality != B.ShadowQuality ||
           A.TextureQuality != B.TextureQuality ||
           A.VisualEffectQuality != B.VisualEffectQuality ||
           A.FoliageQuality != B.FoliageQuality ||
           A.ShadingQuality != B.ShadingQuality ||
           A.MouseSensitivity != B.MouseSensitivity ||
           A.HelpGuide != B.HelpGuide;
}

bool UMIAUIFunctionLibrary::IsKeyStateRepeated(const TArray<FWidgetKeyState>& KeyStates, const EKeyStateAssign Assign) {
    const int32 Index = static_cast<int32>(Assign);
    return KeyStates.IsValidIndex(Index) && KeyStates[Index].bRepeated;
}

bool UMIAUIFunctionLibrary::IsKeyStateEnabled(const TArray<FWidgetKeyState>& KeyStates, const EKeyStateAssign Assign) {
    const int32 Index = static_cast<int32>(Assign);
    return KeyStates.IsValidIndex(Index) && KeyStates[Index].bEnabled;
}

bool UMIAUIFunctionLibrary::IsDecideRR() {
    return EKeys::Virtual_Accept == EKeys::Gamepad_FaceButton_Right;
}

FText UMIAUIFunctionLibrary::GetUIHelpText(const int32 ID) {
    auto* Table = LoadObject<UDataTable>(nullptr, TEXT("/Game/MadeInAbyss/UI/Text/DT_UIHelp.DT_UIHelp"));
    return GetSimpleTextTable(Table, FString::Printf(TEXT("UIHelp_%06d"), ID));
}

TSoftObjectPtr<UTexture2D> UMIAUIFunctionLibrary::GetTutorialPictureSoftObject(const int32 ID) {
    const FString Name = FString::Printf(TEXT("T_EvPic%04d"), ID);
    const auto Platform = GetPlatformTextureKind();
    const TCHAR* Prefix = Platform == EPlatformTextureKind::PTK_PS4 ? TEXT("PS4") : Platform == EPlatformTextureKind::PTK_Switch ? TEXT("Switch") : TEXT("PC");
    return TSoftObjectPtr<UTexture2D>(FSoftObjectPath(FString::Printf(TEXT("/Game/MadeInAbyss/UI/Tutorial/Pictures_%s/%04d/%s.%s"), Prefix, ID, *Name, *Name)));
}

FText UMIAUIFunctionLibrary::GetSystemText(const FString& Key) {
    auto* Table = LoadObject<UDataTable>(nullptr, TEXT("/Game/MadeInAbyss/Core/Database/DT_SystemMessage.DT_SystemMessage"));
    return GetSimpleTextTable(Table, Key);
}

FText UMIAUIFunctionLibrary::GetSimpleTextTable(UDataTable* Table, const FString& Label) {
    const auto* Row = Table ? Table->FindRow<FSimpleTextTableRow>(FName(*Label), TEXT("UI text"), false) : nullptr;
    return Row ? Row->Text : FText::GetEmpty();
}

EPlatformTextureKind UMIAUIFunctionLibrary::GetPlatformTextureKind() {
    const FString Platform = UGameplayStatics::GetPlatformName();
    if (Platform == TEXT("PS4")) return EPlatformTextureKind::PTK_PS4;
    if (Platform == TEXT("Switch")) return EPlatformTextureKind::PTK_Switch;
    return EPlatformTextureKind::PTK_PC;
}

FString UMIAUIFunctionLibrary::GetPictureTextureSoftPath(const EPictureTexKind Kind, const int32 ID) {
    const bool bEnemy = Kind == EPictureTexKind::PTK_Enemy;
    const bool bCharacter = Kind == EPictureTexKind::PTK_Character;
    const FString Name = FString::Printf(TEXT("T_%s%04d"), bEnemy ? TEXT("Enemy") : bCharacter ? TEXT("Chara") : TEXT("Item"), ID);
    return FString::Printf(TEXT("/Game/MadeInAbyss/Art/UI/%s/%s.%s"), bEnemy ? TEXT("Enemy") : bCharacter ? TEXT("Characters") : TEXT("ItemPictures"), *Name, *Name);
}

int32 UMIAUIFunctionLibrary::GetPadIconId(const FKey InKey) {
    static const TMap<FName, int32> Icons = {
        { FName(TEXT("Gamepad_LeftX")), 18 }, { FName(TEXT("Gamepad_LeftY")), 18 },
        { FName(TEXT("Gamepad_RightX")), 19 }, { FName(TEXT("Gamepad_RightY")), 19 },
        { FName(TEXT("Gamepad_LeftStick_Up")), 20 }, { FName(TEXT("Gamepad_LeftStick_Down")), 20 },
        { FName(TEXT("Gamepad_LeftStick_Right")), 22 }, { FName(TEXT("Gamepad_LeftStick_Left")), 22 },
        { FName(TEXT("Gamepad_RightStick_Up")), 21 }, { FName(TEXT("Gamepad_RightStick_Down")), 21 },
        { FName(TEXT("Gamepad_RightStick_Right")), 23 }, { FName(TEXT("Gamepad_RightStick_Left")), 23 },
        { FName(TEXT("Gamepad_LeftThumbstick")), 24 }, { FName(TEXT("Gamepad_RightThumbstick")), 25 },
        { FName(TEXT("Gamepad_Special_Left")), 5 }, { FName(TEXT("Gamepad_Special_Right")), 4 },
        { FName(TEXT("Gamepad_FaceButton_Bottom")), 0 }, { FName(TEXT("Gamepad_FaceButton_Right")), 1 },
        { FName(TEXT("Gamepad_FaceButton_Left")), 3 }, { FName(TEXT("Gamepad_FaceButton_Top")), 2 },
        { FName(TEXT("Gamepad_LeftShoulder")), 6 }, { FName(TEXT("Gamepad_RightShoulder")), 7 },
        { FName(TEXT("Gamepad_LeftTrigger")), 8 }, { FName(TEXT("Gamepad_RightTrigger")), 9 },
        { FName(TEXT("Gamepad_DPad_Up")), 11 }, { FName(TEXT("Gamepad_DPad_Down")), 12 },
        { FName(TEXT("Gamepad_DPad_Right")), 14 }, { FName(TEXT("Gamepad_DPad_Left")), 13 }
    };
    return Icons.FindRef(InKey.GetFName());
}

float UMIAUIFunctionLibrary::GetMouseRotateCoefficient() {
    return -0.5f;
}

float UMIAUIFunctionLibrary::GetKeyStateDownTime(const UObject* WorldContextObject, const TArray<FWidgetKeyState>& KeyStates, const EKeyStateAssign Assign) {
    const int32 Index = static_cast<int32>(Assign);
    if (!KeyStates.IsValidIndex(Index)) return 0.f;
    const UWorld* World = GEngine ? GEngine->GetWorldFromContextObject(WorldContextObject, EGetWorldErrorMode::LogAndReturnNull) : nullptr;
    const auto& Sample = KeyStates[Index];
    return World && Sample.bEnabled && Sample.StartTime > 0.f ? World->GetRealTimeSeconds() - Sample.StartTime : 0.f;
}

int32 UMIAUIFunctionLibrary::GetKeyConfigIconId(const EButtonIconId Button, const bool bMain, const bool bGamePad) {
    const auto* Instance = UMIAGameInstance::GetGameInstance();
    if (!Instance) return INDEX_NONE;
    const TCHAR* Action = TEXT("");
    switch (Button) {
    case EButtonIconId::RD: Action = TEXT("PAD_RD"); break;
    case EButtonIconId::RR: Action = TEXT("PAD_RR"); break;
    case EButtonIconId::RU: Action = TEXT("PAD_RU"); break;
    case EButtonIconId::RL: Action = TEXT("PAD_RL"); break;
    case EButtonIconId::Start: Action = TEXT("PAD_START"); break;
    case EButtonIconId::Select: Action = TEXT("PAD_SELECT"); break;
    case EButtonIconId::L1: Action = TEXT("PAD_L1"); break;
    case EButtonIconId::R1: Action = TEXT("PAD_R1"); break;
    case EButtonIconId::L2: Action = TEXT("PAD_L2"); break;
    case EButtonIconId::R2: Action = TEXT("PAD_R2"); break;
    case EButtonIconId::LU: Action = TEXT("PAD_LU DigitalOnly"); break;
    case EButtonIconId::LD: Action = TEXT("PAD_LD DigitalOnly"); break;
    case EButtonIconId::LL: Action = TEXT("PAD_LL DigitalOnly"); break;
    case EButtonIconId::LR: Action = TEXT("PAD_LR DigitalOnly"); break;
    case EButtonIconId::AnalogR: if (bMain) Action = TEXT("LookUpRate"); break;
    case EButtonIconId::L3: Action = TEXT("PAD_L3"); break;
    case EButtonIconId::R3: Action = TEXT("PAD_R3"); break;
    default: break;
    }
    const FName BindingName = bMain ? FName(Action) : FName(*(FString(TEXT("UI_")) + Action));
    if (BindingName.IsNone()) return INDEX_NONE;
    const auto MatchesDevice = [bGamePad](const FKey& Key) {
        if (bGamePad) return Key.IsGamepadKey();
        return Key.IsMouseButton() || (!Key.IsGamepadKey() && Key.IsBindableInBlueprints());
    };
    const auto Lookup = [bGamePad](const FKey& Key) {
        return Key == EKeys::Invalid ? INDEX_NONE : bGamePad ? GetPadIconId(Key) : GetKeyboardIconId(Key);
    };
    for (const auto& Binding : Instance->InputMapping.ActionMappings) {
        if (Binding.ActionName == BindingName && MatchesDevice(Binding.Key)) return Lookup(Binding.Key);
    }
    for (const auto& Axis : Instance->InputMapping.AxisMappings) {
        if (Axis.AxisName == BindingName && MatchesDevice(Axis.Key) && Axis.Scale >= 0.f) return Lookup(Axis.Key);
    }
    return INDEX_NONE;
}

int32 UMIAUIFunctionLibrary::GetKeyboardIconId(const FKey InKey) {
    if (InKey.GetFName() == FName(TEXT("@"))) return 121;
    static const TMap<FName, int32> Icons = {
        { FName(TEXT("MouseX")), 0 }, { FName(TEXT("MouseY")), 0 },
        { FName(TEXT("LeftMouseButton")), 1 }, { FName(TEXT("RightMouseButton")), 2 },
        { FName(TEXT("MouseWheelAxis")), 3 }, { FName(TEXT("MiddleMouseButton")), 122 },
        { FName(TEXT("ThumbMouseButton")), 124 }, { FName(TEXT("ThumbMouseButton2")), 123 },
        { FName(TEXT("BackSpace")), 5 }, { FName(TEXT("Tab")), 6 },
        { FName(TEXT("Enter")), 7 }, { FName(TEXT("Pause")), 8 },
        { FName(TEXT("CapsLock")), 9 }, { FName(TEXT("Escape")), 10 },
        { FName(TEXT("SpaceBar")), 11 }, { FName(TEXT("PageUp")), 12 },
        { FName(TEXT("PageDown")), 13 }, { FName(TEXT("End")), 14 },
        { FName(TEXT("Home")), 15 }, { FName(TEXT("Left")), 16 },
        { FName(TEXT("Up")), 17 }, { FName(TEXT("Right")), 18 },
        { FName(TEXT("Down")), 19 }, { FName(TEXT("Insert")), 20 },
        { FName(TEXT("Delete")), 21 }, { FName(TEXT("Zero")), 22 },
        { FName(TEXT("One")), 23 }, { FName(TEXT("Two")), 24 },
        { FName(TEXT("Three")), 25 }, { FName(TEXT("Four")), 26 },
        { FName(TEXT("Five")), 27 }, { FName(TEXT("Six")), 28 },
        { FName(TEXT("Seven")), 29 }, { FName(TEXT("Eight")), 30 },
        { FName(TEXT("Nine")), 31 }, { FName(TEXT("A")), 32 },
        { FName(TEXT("B")), 33 }, { FName(TEXT("C")), 34 },
        { FName(TEXT("D")), 35 }, { FName(TEXT("E")), 36 },
        { FName(TEXT("F")), 37 }, { FName(TEXT("G")), 38 },
        { FName(TEXT("H")), 39 }, { FName(TEXT("I")), 40 },
        { FName(TEXT("J")), 41 }, { FName(TEXT("K")), 42 },
        { FName(TEXT("L")), 43 }, { FName(TEXT("M")), 44 },
        { FName(TEXT("N")), 45 }, { FName(TEXT("O")), 46 },
        { FName(TEXT("P")), 47 }, { FName(TEXT("Q")), 48 },
        { FName(TEXT("R")), 49 }, { FName(TEXT("S")), 50 },
        { FName(TEXT("T")), 51 }, { FName(TEXT("U")), 52 },
        { FName(TEXT("V")), 53 }, { FName(TEXT("W")), 54 },
        { FName(TEXT("X")), 55 }, { FName(TEXT("Y")), 56 },
        { FName(TEXT("Z")), 57 }, { FName(TEXT("NumPadZero")), 58 },
        { FName(TEXT("NumPadOne")), 59 }, { FName(TEXT("NumPadTwo")), 60 },
        { FName(TEXT("NumPadThree")), 61 }, { FName(TEXT("NumPadFour")), 62 },
        { FName(TEXT("NumPadFive")), 63 }, { FName(TEXT("NumPadSix")), 64 },
        { FName(TEXT("NumPadSeven")), 65 }, { FName(TEXT("NumPadEight")), 66 },
        { FName(TEXT("NumPadNine")), 67 }, { FName(TEXT("Multiply")), 68 },
        { FName(TEXT("Add")), 69 }, { FName(TEXT("Subtract")), 70 },
        { FName(TEXT("Decimal")), 71 }, { FName(TEXT("Divide")), 72 },
        { FName(TEXT("F1")), 73 }, { FName(TEXT("F2")), 74 },
        { FName(TEXT("F3")), 75 }, { FName(TEXT("F4")), 76 },
        { FName(TEXT("F5")), 77 }, { FName(TEXT("F6")), 78 },
        { FName(TEXT("F7")), 79 }, { FName(TEXT("F8")), 80 },
        { FName(TEXT("F9")), 81 }, { FName(TEXT("F10")), 82 },
        { FName(TEXT("F11")), 83 }, { FName(TEXT("F12")), 84 },
        { FName(TEXT("NumLock")), 85 }, { FName(TEXT("ScrollLock")), 86 },
        { FName(TEXT("LeftShift")), 87 }, { FName(TEXT("RightShift")), 88 },
        { FName(TEXT("LeftControl")), 89 }, { FName(TEXT("RightControl")), 90 },
        { FName(TEXT("LeftAlt")), 91 }, { FName(TEXT("RightAlt")), 92 },
        { FName(TEXT("LeftCommand")), 93 }, { FName(TEXT("RightCommand")), 94 },
        { FName(TEXT("Semicolon")), 95 }, { FName(TEXT("Equals")), 96 },
        { FName(TEXT("Comma")), 97 }, { FName(TEXT("Underscore")), 98 },
        { FName(TEXT("Hyphen")), 99 }, { FName(TEXT("Period")), 100 },
        { FName(TEXT("Slash")), 101 }, { FName(TEXT("Tilde")), 102 },
        { FName(TEXT("LeftBracket")), 103 }, { FName(TEXT("Backslash")), 104 },
        { FName(TEXT("RightBracket")), 105 }, { FName(TEXT("Apostrophe")), 106 },
        { FName(TEXT("Ampersand")), 107 }, { FName(TEXT("Asterix")), 108 },
        { FName(TEXT("Caret")), 109 }, { FName(TEXT("Colon")), 110 },
        { FName(TEXT("Dollar")), 111 }, { FName(TEXT("Exclamation")), 112 },
        { FName(TEXT("LeftParantheses")), 113 }, { FName(TEXT("RightParantheses")), 114 },
        { FName(TEXT("Quote")), 115 }, { FName(TEXT("A_AccentGrave")), 116 },
        { FName(TEXT("E_AccentGrave")), 117 }, { FName(TEXT("E_AccentAigu")), 118 },
        { FName(TEXT("C_Cedille")), 119 }, { FName(TEXT("Section")), 120 }
    };
    return Icons.FindRef(InKey.GetFName());
}

FString UMIAUIFunctionLibrary::GetItemTextureSoftPath(const int32 ID) {
    const int32 PictureID = ID == 4915 ? 3001 : ID == 4910 ? 4370 : ID;
    const FString Asset = FString::Printf(TEXT("T_Item%04d"), PictureID);
    return FString::Printf(TEXT("/Game/MadeInAbyss/Art/UI/ItemPictures/%s.%s"), *Asset, *Asset);
}

TSoftClassPtr<UObject> UMIAUIFunctionLibrary::GetEventPictureWidgetClass(const int32 ID) {
    const FString Name = FString::Printf(TEXT("WBP_EvPic%04d"), ID);
    return TSoftClassPtr<UObject>(FSoftObjectPath(FString::Printf(TEXT("/Game/MadeInAbyss/UI/Event/Pictures/%04d/%s.%s_C"), ID, *Name, *Name)));
}

TSoftObjectPtr<UTexture2D> UMIAUIFunctionLibrary::GetEventPictureSoftObject(const int32 ID) {
    const FString Name = FString::Printf(TEXT("T_EvPic%04d"), ID);
    return TSoftObjectPtr<UTexture2D>(FSoftObjectPath(FString::Printf(TEXT("/Game/MadeInAbyss/UI/Event/Pictures/%04d/%s.%s"), ID, *Name, *Name)));
}

int32 UMIAUIFunctionLibrary::GetCopyrightIndex() {
    auto* Game = UMIAGameInstance::GetGameInstance();
    return !Game || Game->Option.DisplayLanguage == 1 ? 0 : 3;
}

EButtonTextureKind UMIAUIFunctionLibrary::GetButtonTextureKindFromGuide(const int32 Value) {
    const uint8 Guide = static_cast<uint8>(Value);
    return EButtonTextureKind(Guide == 1 ? 0 : Guide == 2 ? 3 : 2);
}

EButtonTextureKind UMIAUIFunctionLibrary::GetButtonTextureKind() {
    const auto Platform = GetPlatformTextureKind();
    if (Platform == EPlatformTextureKind::PTK_PS4) return EButtonTextureKind::BTK_PS4;
    if (Platform == EPlatformTextureKind::PTK_Switch) return EButtonTextureKind::BTK_Switch;
    const auto* Game = UMIAGameInstance::GetGameInstance();
    return Game ? GetButtonTextureKindFromGuide(Game->Option.HelpGuide) : EButtonTextureKind::BTK_PC;
}

bool UMIAUIFunctionLibrary::EqualEqual_Option(const FMIAOption& A, const FMIAOption& B) {
    return !NotEqual_Option(A, B);
}

FString UMIAUIFunctionLibrary::DeleteRubyString(const FString& Message) {
    if (Message.Len() < 2) return Message;
    FString Result;
    Result.Reserve(Message.Len());
    bool bRuby = false;
    bool bReading = false;
    for (int32 Index = 0; Index < Message.Len(); ++Index) {
        const TCHAR Current = Message[Index];
        const bool bHasNext = Index + 1 < Message.Len();
        if (bHasNext && !bRuby && Current == TEXT('<') && Message[Index + 1] == TEXT('|')) {
            bRuby = true;
            ++Index;
        } else if (bHasNext && bRuby && !bReading && Current == TEXT('|')) {
            bReading = true;
        } else if (bHasNext && bReading && Current == TEXT('|') && Message[Index + 1] == TEXT('>')) {
            bReading = bRuby = false;
            ++Index;
        } else if (!bReading && Current != 0) {
            Result.AppendChar(Current);
        }
    }
    return Result;
}

int32 UMIAUIFunctionLibrary::ConvertQTEKeyboardId(const int32 ButtonId) {
    static constexpr int32 Keys[] = { 50, 35, 54, 32 };
    return ButtonId >= 0 && ButtonId < 4 ? Keys[ButtonId] : ButtonId;
}

int32 UMIAUIFunctionLibrary::ConvDefaultKeyboardId(const int32 ButtonId, const bool bMain) {
    static const int32 Main[] = {89,11,36,37,10,6,87,49,2,1,10,51,38,32,55};
    static const int32 Other[] = {7,11,36,48,10,6,89,87,57,55,10,54,50,32,35};
    if (ButtonId >= 0 && ButtonId < 15) return (bMain ? Main : Other)[ButtonId];
    if (ButtonId == 19 || ButtonId == 21) return 0;
    if (ButtonId == 24) return 37;
    if (ButtonId == 25) return bMain ? 57 : 49;
    return ButtonId;
}

void UMIAUIFunctionLibrary::CalcDepthMeter(const float InDepth, float& Analog, int32& Remaining) {
    const int32 Tenths = FMath::FloorToInt(InDepth * 10.f);
    Analog = static_cast<float>(Tenths % 100) * 0.1f;
    Remaining = (Tenths / 100) * 10;
}

void UMIAUIFunctionLibrary::CalcDepthIcon(const int32 Value, const int32 Old, const bool bAddition, int32& ConvVal, int32& ConvOld, int32& Inheriting) {
    ConvVal = Value;
    ConvOld = Old;
    Inheriting = 0;
    if (bAddition && Value < Old) {
        ConvVal += 10;
        if (ConvVal > 10) { Inheriting = Value; ConvVal = 10; }
    } else if (!bAddition && Old < Value) {
        ConvOld += 10;
        if (ConvOld > 10) { Inheriting = -Old; ConvVal = 0; ConvOld = Old; }
    }
}

bool UMIAUIFunctionLibrary::AddToPlayerScreen(UUserWidget* Widget, int32 ZOrder) {
    return Widget && Widget->AddToPlayerScreen(ZOrder);
}


