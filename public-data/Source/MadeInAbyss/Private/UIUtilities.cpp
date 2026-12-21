#include "UIUtilities.h"
#include "GameFramework/InputSettings.h"
#include "MIAUIFunctionLibrary.h"
#include "Components/ListView.h"
#include "Application/SlateApplicationBase.h"
#include "Fonts/FontMeasure.h"
#include "Rendering/SlateRenderer.h"

namespace MIAInput {
bool Bound(const FKey& Key, const FString& Action) {
    const UInputSettings* Settings = GetDefault<UInputSettings>();
    TArray<FInputActionKeyMapping> Entries;
    Settings->GetActionMappingByName(FName(*Action), Entries);
    for (const auto& Binding : Entries) {
        if (Binding.Key == Key) return true;
    }
    return false;
}

template <class Enum>
void Select(const FKey& Key, int32 Mask, int32 Last, Enum& Result, int32 DigitalFilter = -1) {
    const UEnum* Names = StaticEnum<Enum>();
    for (int32 I = 1; I <= Last; ++I) {
        if (!(static_cast<uint32>(Mask) & (1u << (I - 1)))) continue;
        const FString Action = FString(TEXT("UI_")) + Names->GetNameStringByValue(I);
        if (!Bound(Key, Action)) continue;
        if (DigitalFilter >= 0 && Bound(Key, Action + TEXT(" DigitalOnly")) != (DigitalFilter != 0)) continue;
        Result = static_cast<Enum>(I);
        return;
    }
}
}

UUIUtilities::UUIUtilities() {
}

void UUIUtilities::SelectDPadAssignWithMask(const FKeyEvent KeyEvent, const int32 MaskFlag, EDPadAssign& DPadAssign) {
    MIAInput::Select(KeyEvent.GetKey(), MaskFlag, 4, DPadAssign);
}

void UUIUtilities::SelectDPadAssignWithLStickFlag(const FKeyEvent KeyEvent, const int32 MaskFlag, const bool bLeftStick, EDPadAssign& DPadAssign) {
    MIAInput::Select(KeyEvent.GetKey(), MaskFlag, 4, DPadAssign, bLeftStick ? 1 : 0);
}

void UUIUtilities::SelectDPadAssign(const FKeyEvent KeyEvent, EDPadAssign& DPadAssign) {
    SelectDPadAssignWithMask(KeyEvent, 0xffff, DPadAssign);
}

void UUIUtilities::SelectDAnalogAssignWithMask(const FKeyEvent KeyEvent, const int32 MaskFlag, EDAnalogAssign& DAnalogAssign) {
    MIAInput::Select(KeyEvent.GetKey(), MaskFlag, 4, DAnalogAssign);
}

void UUIUtilities::SelectDAnalogAssign(const FKeyEvent KeyEvent, EDAnalogAssign& DAnalogAssign) {
    SelectDAnalogAssignWithMask(KeyEvent, 0xffff, DAnalogAssign);
}

void UUIUtilities::SelectButtonAssignWithMask(const FKeyEvent KeyEvent, const int32 MaskFlag, EButtonAssign& ButtonAssign) {
    EButtonAssign Match = EButtonAssign::None;
    MIAInput::Select(KeyEvent.GetKey(), MaskFlag, 12, Match);
    if (Match == EButtonAssign::None) return;
    ButtonAssign = Match;
}

void UUIUtilities::SelectButtonAssign(const FKeyEvent KeyEvent, EButtonAssign& ButtonAssign) {
    SelectButtonAssignWithMask(KeyEvent, 0xffff, ButtonAssign);
}

void UUIUtilities::PressedButtonAssign(const FKeyEvent KeyEvent, const int32 MaskFlag, const TArray<FWidgetKeyState>& KeyStates, EButtonAssign& ButtonAssign) {
    SelectButtonAssignWithMask(KeyEvent, MaskFlag, ButtonAssign);
    if (ButtonAssign != EButtonAssign::None) {
        const auto State = static_cast<EKeyStateAssign>(static_cast<uint8>(ButtonAssign) + 3);
        if (UMIAUIFunctionLibrary::IsKeyStateRepeated(KeyStates, State)) ButtonAssign = EButtonAssign::None;
    }
}

FVector2D UUIUtilities::MeasureString(const FString& Message, const FSlateFontInfo& Info) {
    if (!FSlateApplicationBase::IsInitialized()) return FVector2D::ZeroVector;
    auto* Renderer = FSlateApplicationBase::Get().GetRenderer();
    return Renderer ? Renderer->GetFontMeasureService()->Measure(Message, Info, 1.f) : FVector2D::ZeroVector;
}

bool UUIUtilities::IsPressedKey(const FKeyEvent InKeyEvent, const FKey Key) {
    return InKeyEvent.GetKey() == Key && !InKeyEvent.IsRepeat();
}

bool UUIUtilities::IsFocusCausedByWindowActivate(const FFocusEvent Event) {
    return Event.GetCause() == EFocusCause::WindowActivate;
}

bool UUIUtilities::IsFocusCausedByOtherWidgetLostFocus(const FFocusEvent Event) {
    return Event.GetCause() == EFocusCause::OtherWidgetLostFocus;
}

bool UUIUtilities::IsFocusCausedByNavigation(const FFocusEvent Event) {
    return Event.GetCause() == EFocusCause::Navigation;
}

bool UUIUtilities::IsFocusCausedByMouse(const FFocusEvent Event) {
    return Event.GetCause() == EFocusCause::Mouse;
}

bool UUIUtilities::IsFocusCausedByDirect(const FFocusEvent Event) {
    return Event.GetCause() == EFocusCause::SetDirectly;
}

bool UUIUtilities::IsFocusCausedByClear(const FFocusEvent Event) {
    return Event.GetCause() == EFocusCause::Cleared;
}

TArray<UUserWidget*> UUIUtilities::GetSortedDisplayedListViewWidgets(UListView* ListView) {
    TArray<UUserWidget*> Displayed;
    if (ListView) for (auto* Item : ListView->GetListItems()) {
        if (auto* Entry = ListView->GetEntryWidgetFromItem<UUserWidget>(Item)) Displayed.Add(Entry);
    }
    return Displayed;
}


