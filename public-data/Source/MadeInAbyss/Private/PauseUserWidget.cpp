#include "PauseUserWidget.h"
#include "UObject/UnrealType.h"
#include "Animation/UMGSequencePlayer.h"
#include "MIAPlayerController.h"
#include "UIUtilities.h"
#include "MIAUIFunctionLibrary.h"

UPauseUserWidget::UPauseUserWidget() : UUserWidget(FObjectInitializer::Get()) {
    this->bWidgetStartWithTickEnabled = false;
    this->bTickEvenWhenPaused = true;
    this->TickDeltaTime = 0.00f;
    this->bWidgetKeyStateEnabled = false;
    this->bConvertSpecialButton = true;
    this->bWidgetAnalogEnabled = false;
    this->IsReturnAnalogChanged = false;
    this->LeftDeadZone = 0.20f;
    this->RightDeadZone = 0.20f;
    this->bWidgetMouseEnabled = false;
    this->IsReturnMouseChanged = false;
    this->bWidgetMouseWheelEnabled = false;
    this->bInputMouseButtonEnabled = false;
    this->bCallKeyDownByInputMouseButton = false;
    this->bMouseDownButtonEnabled = false;
}

void UPauseUserWidget::WidgetSelectButtonAssignWithMask(const FKeyEvent InKeyEvent, const int32 MaskFlag, EButtonAssign& ButtonAssign) {
    EButtonAssign Match = EButtonAssign::None;
    UUIUtilities::SelectButtonAssignWithMask(InKeyEvent, MaskFlag, Match);
    if (Match != EButtonAssign::None) {
        ButtonAssign = Match;
        return;
    }
    for (const auto& Entry : RegisterKeyStates) {
        if (!Entry.bJudge || Entry.Key != InKeyEvent.GetKey() || Entry.Assign == EButtonAssign::None) continue;
        if (static_cast<uint32>(MaskFlag) & (1u << (static_cast<uint8>(Entry.Assign) - 1))) {
            ButtonAssign = Entry.Assign;
            return;
        }
    }
}

void UPauseUserWidget::WidgetPressedButtonAssign(const FKeyEvent InKeyEvent, const int32 MaskFlag, const bool bForced, EButtonAssign& ButtonAssign) {
    WidgetSelectButtonAssignWithMask(InKeyEvent, MaskFlag, ButtonAssign);
    if (ButtonAssign == EButtonAssign::None || (!bForced && (!IsVisible() || !bWidgetPadEnabled || !bWidgetKeyStateEnabled))) return;
    EButtonAssign Button = ButtonAssign;
    if (!bConvertSpecialButton && UMIAUIFunctionLibrary::IsDecideRR()) {
        if (Button == EButtonAssign::PAD_OK) Button = EButtonAssign::PAD_CANCEL;
        else if (Button == EButtonAssign::PAD_CANCEL) Button = EButtonAssign::PAD_OK;
    }
    auto* Controller = Cast<AMIAPlayerController>(GetOwningPlayer());
    if (Controller && Controller->IsButtonRepeated(static_cast<EKeyStateAssign>(static_cast<uint8>(Button) + 3))) {
        ButtonAssign = EButtonAssign::None;
    } else if (bWidgetKeyStateEnabled && InKeyEvent.IsRepeat() && IsRegisterKey(InKeyEvent)) {
        ButtonAssign = EButtonAssign::None;
    }
}

void UPauseUserWidget::WidgetPadEnabled_Implementation(const bool bInEnabled) {
    bWidgetPadEnabled = bInEnabled;
    if (!bInEnabled && bWidgetKeyStateEnabled) TickDeltaTime = 0.f;
}

void UPauseUserWidget::SetWidgetStartWithTickEnabled(bool bInWidgetStartWithTickEnabled) {
    bWidgetStartWithTickEnabled = bInWidgetStartWithTickEnabled;
    if (auto* Flag = FindFProperty<FBoolProperty>(UUserWidget::StaticClass(), TEXT("bHasScriptImplementedTick"))) {
        Flag->SetPropertyValue_InContainer(this, bWidgetStartWithTickEnabled);
    }
}

void UPauseUserWidget::SetWidgetRegisterKeyState(const FKeyEvent InKeyEvent, const bool IsUp) {
    const FKey PressedKey = InKeyEvent.GetKey();
    for (auto& Entry : RegisterKeyStates) {
        if (!Entry.bJudge || Entry.Key != PressedKey) continue;
        Entry.State.bEnabled = !IsUp;
        Entry.State.bRepeated = !IsUp && InKeyEvent.IsRepeat();
        if (!Entry.State.bRepeated) Entry.State.RepeatCount = 0;
        else if (Entry.State.RepeatCount < 255) ++Entry.State.RepeatCount;
        if (!IsUp) bRegisterKeyPressed = true;
    }
}

void UPauseUserWidget::SetWidgetMouseEnabled(bool bFlag) {
    bWidgetMouseEnabled = bFlag;
}

void UPauseUserWidget::SetWidgetAnalogEnabled(const bool bFlag) {
    bWidgetAnalogEnabled = bFlag;
}

void UPauseUserWidget::SetTickableWhenPaused(bool bTickableWhenPaused) {
    bTickEvenWhenPaused = bTickableWhenPaused;
}

void UPauseUserWidget::SetRegisterKeyJudgeFlag(const int32 Index, const bool bFlag) {
    if (RegisterKeyStates.IsValidIndex(Index)) RegisterKeyStates[Index].bJudge = bFlag;
}

void UPauseUserWidget::RegisterLongPresseButton(const EButtonAssign Assign, const float Time) {
    LongPressTime = Time;
    LongPressButton = Assign;
}











bool UPauseUserWidget::IsRegisterKeyButtonRepeated(const EButtonAssign Assign) const {
    if (!bWidgetKeyStateEnabled) return false;
    for (const auto& Entry : RegisterKeyStates) {
        if (Entry.bJudge && Entry.Assign == Assign && Entry.State.bRepeated) return true;
    }
    return false;
}

bool UPauseUserWidget::IsRegisterKeyButtonEnabled(const EButtonAssign Assign) const {
    if (!bWidgetKeyStateEnabled) return false;
    for (const auto& Entry : RegisterKeyStates) {
        if (Entry.bJudge && Entry.Assign == Assign && Entry.State.bEnabled) return true;
    }
    return false;
}

bool UPauseUserWidget::IsRegisterKey(const FKeyEvent InKeyEvent) const {
    for (const auto& Entry : RegisterKeyStates) {
        if (Entry.bJudge && Entry.Key == InKeyEvent.GetKey()) return true;
    }
    return false;
}

bool UPauseUserWidget::IsLongPressingButton() const {
    return LongPressButton != EButtonAssign::None;
}

bool UPauseUserWidget::IsDPadRepeated(const EDPadAssign Assign, const bool bForced) {
    if (!bForced && (!IsVisible() || !bWidgetPadEnabled || !bWidgetKeyStateEnabled)) return false;
    auto* Controller = Cast<AMIAPlayerController>(GetOwningPlayer());
    if (!Controller || Assign == EDPadAssign::None) return false;
    return Controller->IsButtonRepeated(static_cast<EKeyStateAssign>(static_cast<int32>(Assign) - 1));
}

bool UPauseUserWidget::IsDPadEnabled(const EDPadAssign Assign, const bool bForced) {
    if (!bForced && (!IsVisible() || !bWidgetPadEnabled || !bWidgetKeyStateEnabled)) return false;
    auto* Controller = Cast<AMIAPlayerController>(GetOwningPlayer());
    if (!Controller || Assign == EDPadAssign::None) return false;
    return Controller->IsButtonEnabled(static_cast<EKeyStateAssign>(static_cast<int32>(Assign) - 1));
}

bool UPauseUserWidget::IsButtonRepeated(const EButtonAssign Assign, const bool bForced) {
    if (!bForced && (!IsVisible() || !bWidgetPadEnabled || !bWidgetKeyStateEnabled)) return false;
    EButtonAssign Button = Assign;
    if (!bConvertSpecialButton && UMIAUIFunctionLibrary::IsDecideRR()) {
        if (Button == EButtonAssign::PAD_OK) Button = EButtonAssign::PAD_CANCEL;
        else if (Button == EButtonAssign::PAD_CANCEL) Button = EButtonAssign::PAD_OK;
    }
    auto* Controller = Cast<AMIAPlayerController>(GetOwningPlayer());
    if (Controller && Button != EButtonAssign::None &&
        Controller->IsButtonRepeated(static_cast<EKeyStateAssign>(static_cast<uint8>(Button) + 3))) return true;
    return IsRegisterKeyButtonRepeated(Button);
}

bool UPauseUserWidget::IsButtonEnabled(const EButtonAssign Assign, const bool bForced) {
    if (!bForced && (!IsVisible() || !bWidgetPadEnabled || !bWidgetKeyStateEnabled)) return false;
    auto* Controller = Cast<AMIAPlayerController>(GetOwningPlayer());
    EButtonAssign Button = Assign;
    if (!bConvertSpecialButton && UMIAUIFunctionLibrary::IsDecideRR()) {
        if (Button == EButtonAssign::PAD_OK) Button = EButtonAssign::PAD_CANCEL;
        else if (Button == EButtonAssign::PAD_CANCEL) Button = EButtonAssign::PAD_OK;
    }
    if (Button == EButtonAssign::None) return false;
    if (Controller && Controller->IsButtonEnabled(static_cast<EKeyStateAssign>(static_cast<uint8>(Button) + 3))) return true;
    if (bWidgetKeyStateEnabled && Controller) {
        for (const auto& Key : RegisterKeyStates) {
            if (Key.bJudge && Key.Assign == Button && Controller->IsInputKeyDown(Key.Key)) return true;
        }
    }
    return false;
}

bool UPauseUserWidget::GetWidgetStartWithTickEnabled() const {
    return bWidgetStartWithTickEnabled;
}

bool UPauseUserWidget::GetWidgetPadEnabled() const {
    return bWidgetPadEnabled;
}

bool UPauseUserWidget::GetWidgetKeyStateEnabled() const {
    return bWidgetKeyStateEnabled != 0;
}

bool UPauseUserWidget::GetTickableWhenPaused() const {
    return bTickEvenWhenPaused;
}

TArray<FWidgetKeyState> UPauseUserWidget::GetKeyStates() {
    TArray<FWidgetKeyState> Result;
    auto* Controller = Cast<AMIAPlayerController>(GetOwningPlayer());
    if (!Controller) return Result;
    Result.Reserve(16);
    for (int32 Index = 0; Index < 16; ++Index) {
        const auto Assign = static_cast<EKeyStateAssign>(Index);
        FWidgetKeyState Sample;
        Sample.bEnabled = Controller->IsButtonEnabled(Assign);
        Sample.bRepeated = Controller->IsButtonRepeated(Assign);
        Sample.StartTime = Controller->GetWidgetKeyStart(Assign);
        Sample.RepeatCount = static_cast<uint8>(Controller->GetWidgetRepeatCount(Index));
        Result.Add(Sample);
    }
    return Result;
}

int32 UPauseUserWidget::GetDPadRepeateCount(const EDPadAssign Assign, const bool bForced) {
    if (!bForced && (!IsVisible() || !bWidgetPadEnabled || !bWidgetKeyStateEnabled)) return 0;
    auto* Controller = Cast<AMIAPlayerController>(GetOwningPlayer());
    if (!Controller || Assign == EDPadAssign::None) return 0;
    return Controller->GetWidgetRepeatCount(static_cast<int32>(Assign) - 1);
}

float UPauseUserWidget::GetCurrentAnimFrame(UUMGSequencePlayer* seqPlayer) const {
    return seqPlayer ? static_cast<float>(seqPlayer->GetCurrentTime().AsSeconds()) : 0.f;
}

int32 UPauseUserWidget::GetButtonRepeateCount(const EButtonAssign Assign, const bool bForced) {
    if (!bForced && (!IsVisible() || !bWidgetPadEnabled || !bWidgetKeyStateEnabled)) return 0;
    const auto* Controller = Cast<AMIAPlayerController>(GetOwningPlayer());
    if (!Controller || Assign == EButtonAssign::None) return 0;
    return Controller->GetWidgetRepeatCount(static_cast<int32>(Assign) + 3);
}


