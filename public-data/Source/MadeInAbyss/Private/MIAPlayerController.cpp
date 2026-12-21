#include "MIAPlayerController.h"
#include "MIASequenceInterface.h"
#include "Kismet/GameplayStatics.h"
#include "Components/ActorComponent.h"
#include "MIAAbyssControllerInterface.h"
#include "Engine/World.h"

AMIAPlayerController::AMIAPlayerController(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->ClickEventKeys.AddDefaulted(1);
    this->EventPartsWidget = NULL;
    this->EventPartsWidgetZOrder = 0;
    this->bCanOpenMenu = true;
    this->bCanOpenSystemMenu = true;
    this->bMenuOpenBan = false;
    this->bOpenedSystemMenu = false;
    this->bIsEventPlay = false;
    this->bDisableSkipConfirm = false;
    this->bHUDControlFlag = true;
    this->bShowedMenu = false;
}



bool AMIAPlayerController::SetOpenedSystemMenu(const bool bFlag) {
    bOpenedSystemMenu = bFlag;
    return false;
}


bool AMIAPlayerController::SetMenuOpenBan(const bool bFlag) {
    bMenuOpenBan = bFlag;
    return false;
}

bool AMIAPlayerController::SetHUDControl_Implementation(const bool bFlag) {
    return false;
}



void AMIAPlayerController::SetDisableSkipConfirm() {
    bDisableSkipConfirm = true;
}

void AMIAPlayerController::ReleaseSupporterPanel(const int32 Index) {
    if (GetClass()->ImplementsInterface(UMIAAbyssControllerInterface::StaticClass())) {
        IMIAAbyssControllerInterface::Execute_ReleaseSupporterLifeBar(this, Index);
    }
}






bool AMIAPlayerController::IsRegdButtonReleased(const EKeyStateAssign Assign) {
    return (RegisteredReleased & (1u << (static_cast<uint8>(Assign) & 31))) != 0;
}

bool AMIAPlayerController::IsRegdButtonPressed(const EKeyStateAssign Assign) {
    return (RegisteredPressed & (1u << (static_cast<uint8>(Assign) & 31))) != 0;
}

bool AMIAPlayerController::IsRegdButtonEnabled(const EKeyStateAssign Assign) {
    return (RegisteredEnabled & (1u << (static_cast<uint8>(Assign) & 31))) != 0;
}

bool AMIAPlayerController::IsOpenedMenu_Implementation() const {
    return bShowedMenu || bOpenedSystemMenu;
}




bool AMIAPlayerController::IsButtonRepeated(const EKeyStateAssign Assign) {
    return (WidgetRepeated & (1u << (static_cast<uint8>(Assign) & 31))) != 0;
}

bool AMIAPlayerController::IsButtonReleased(const EKeyStateAssign Assign) {
    return (WidgetReleased & (1u << (static_cast<uint8>(Assign) & 31))) != 0;
}

bool AMIAPlayerController::IsButtonPressed(const EKeyStateAssign Assign) {
    return (WidgetPressed & (1u << (static_cast<uint8>(Assign) & 31))) != 0;
}

bool AMIAPlayerController::IsButtonEnabled(const EKeyStateAssign Assign) {
    return (WidgetEnabled & (1u << (static_cast<uint8>(Assign) & 31))) != 0;
}

void AMIAPlayerController::HideInSequence(bool bHide) {
    if (bHidingForSequence == bHide) return;
    bHidingForSequence = bHide;
    if (bHide) BackupHideFlags.Empty();

    TArray<AActor*> TaggedActors;
    UGameplayStatics::GetAllActorsWithTag(this, TEXT("HideInSequence"), TaggedActors);
    for (AActor* Actor : TaggedActors) {
        if (!IsValid(Actor)) continue;
        if (bHide) BackupHideFlags.Add(Actor, Actor->IsHidden());
        const bool bRestoreHidden = bHide || BackupHideFlags.FindRef(Actor);
        Actor->SetActorHiddenInGame(bRestoreHidden);
        if (Actor->GetClass()->ImplementsInterface(UMIASequenceInterface::StaticClass())) {
            IMIASequenceInterface::Execute_OnHideInSequence(Actor, bRestoreHidden);
        }
        for (UActorComponent* Component : Actor->GetComponentsByInterface(UMIASequenceInterface::StaticClass())) {
            if (IsValid(Component)) IMIASequenceInterface::Execute_OnHideInSequence(Component, bRestoreHidden);
        }
    }
    if (bHide) {
        UGameplayStatics::GetAllActorsWithTag(this, TEXT("DestroyInSequence"), TaggedActors);
        for (AActor* Actor : TaggedActors) {
            if (IsValid(Actor)) Actor->Destroy();
        }
    } else {
        BackupHideFlags.Empty();
    }
}


FVector2D AMIAPlayerController::GetRightInputAxis() {
    return SampledRightAxis;
}

int32 AMIAPlayerController::GetRegdButtonEnabledBit() const {
    return static_cast<int32>(RegisteredEnabled);
}

FVector2D AMIAPlayerController::GetLeftInputAxis() {
    return SampledLeftAxis;
}

float AMIAPlayerController::GetKeyStateDownTime(const EKeyStateAssign Assign) {
    const UWorld* World = GetWorld();
    if (!World || !IsButtonEnabled(Assign)) return 0.f;
    const float StartTime = GetWidgetKeyStart(Assign);
    return StartTime > 0.f ? World->GetRealTimeSeconds() - StartTime : 0.f;
}


int32 AMIAPlayerController::GetButtonEnabledBit() const {
    return static_cast<int32>(WidgetEnabled);
}

bool AMIAPlayerController::CanOpenSystemMenu_Implementation() const {
    return !bMenuOpenBan && bCanOpenSystemMenu;
}

bool AMIAPlayerController::CanOpenMenu_Implementation() const {
    return !bMenuOpenBan && bCanOpenMenu;
}

void AMIAPlayerController::SetWidgetInputState(uint32 Enabled, uint32 Pressed, uint32 Released, uint32 Repeated, const TArray<uint8>& DPadCounts) {
    WidgetEnabled = Enabled;
    WidgetPressed = Pressed;
    WidgetReleased = Released;
    WidgetRepeated = Repeated;
    WidgetDPadCounts = DPadCounts;
}

int32 AMIAPlayerController::GetWidgetRepeatCount(int32 Direction) const {
    return WidgetDPadCounts.IsValidIndex(Direction) ? WidgetDPadCounts[Direction] : 0;
}

void AMIAPlayerController::SetControllerSample(uint32 Enabled, uint32 Pressed, uint32 Released, FVector2D Left, FVector2D Right, const TArray<float>& StartTimes) {
    RegisteredEnabled = Enabled;
    RegisteredPressed = Pressed;
    RegisteredReleased = Released;
    SampledLeftAxis = Left;
    SampledRightAxis = Right;
    ButtonStartTimes = StartTimes;
}
