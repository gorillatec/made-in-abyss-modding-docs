#include "MIAGA_Player_FishingBase.h"
#include "MIAPlayerBase.h"
#include "MIAFishSpawn.h"
#include "GameFramework/CharacterMovementComponent.h"
#include "MIACharacterStatus.h"
#include "MIASingletonObject.h"
#include "MIAFishingPointInterface.h"
#include "MIAHoldingItem_FishingRodBase.h"
#include "MIACableComponent.h"

UMIAGA_Player_FishingBase::UMIAGA_Player_FishingBase() {
    this->bDisableMove = true;
    this->bForceCloseRingMenu = true;
    this->bNotAllowEquip = true;
    this->RefGimmick = NULL;
    this->RefFishingArea = NULL;
    this->RefSpawner = NULL;
    this->RefFishingRod = NULL;
    this->FishOnGroundActorClass = NULL;
    this->FFB_FishOn = NULL;
    this->FFB_Fighting = NULL;
}

void UMIAGA_Player_FishingBase::OnPulledHookSuccess() {
    BP_OnExitWaterSurface(WaterEntryPoint, WaterEntryRotation, true);
}

void UMIAGA_Player_FishingBase::OnPulledHookFail() {
    BP_OnExitWaterSurface(WaterEntryPoint, WaterEntryRotation, false);
}

void UMIAGA_Player_FishingBase::OnItemBroken() {
    bFishingItemBroken = true;
}

void UMIAGA_Player_FishingBase::OnEntryWaterSurface(const FVector& EntryPoint, const FRotator& surfaceRot) {
    WaterEntryPoint = EntryPoint;
    WaterEntryRotation = surfaceRot;
    BP_OnEntryWaterSurface(EntryPoint, surfaceRot);
}

void UMIAGA_Player_FishingBase::OnEndPlayGotFish() {
    if (RefPlayer) RefPlayer->RemoveGameplayTagWithNotifyToAnimBP(FGameplayTag::RequestGameplayTag(TEXT("State.Fishing.CatchIdle"), false));
    auto* Point = FishingPointActor.Get();
    if (Point && Point->GetClass()->ImplementsInterface(UMIAFishingPointInterface::StaticClass())) {
        IMIAFishingPointInterface::Execute_StartFishOnGround(Point);
    }
    if (RefFishingRod) {
        if (RefFishingRod->FishingLineFloatHook) {
            auto* Line = RefFishingRod->FishingLineFloatHook;
            Line->bHangActor = true;
            Line->SetAttachEndTo(RefFishingRod->HookActor, NAME_None);
        }
        if (RefFishingRod->HookedFishActor) RefFishingRod->HookedFishActor->SetActorHiddenInGame(true);
    }
    if (RefSpawner) RefSpawner->FishhookCollect();
    if (bConsumeRodDurability) {
        if (RefPlayer && RefPlayer->StatusManager && RefPlayer->StatusManager->DecSelectWeaponDurable()) {
            if (auto* Singleton = UMIASingletonObject::GetInstance()) Singleton->PlayActionSe(RefPlayer, 9, 20, 0);
            RefPlayer->OnWeaponBrokenDelegate.Broadcast();
        }
        bConsumeRodDurability = false;
    }
    K2_EndAbility();
}

void UMIAGA_Player_FishingBase::OnEndPlayFishOn() {
}

void UMIAGA_Player_FishingBase::OnEndPlayFailed() {
    if (RefPlayer) {
        RefPlayer->RemoveGameplayTag(FGameplayTag::RequestGameplayTag(TEXT("State.Fishing.HoldIdle"),false));
        RefPlayer->RemoveGameplayTag(FGameplayTag::RequestGameplayTag(TEXT("State.Fishing.CatchIdle"),false));
    }
    if (IsActive()) K2_EndAbility();
}

void UMIAGA_Player_FishingBase::OnEndPlayCatchFish() {
    if (!RefPlayer) return;
    RefPlayer->RemoveGameplayTag(FGameplayTag::RequestGameplayTag(TEXT("State.Fishing.HoldIdle"),false));
    RefPlayer->AddGameplayTag(FGameplayTag::RequestGameplayTag(TEXT("State.Fishing.CatchIdle"),false));
}

void UMIAGA_Player_FishingBase::OnEndPlayCastHookFailed() {
}

void UMIAGA_Player_FishingBase::OnEndPlayCastHook() {
    if (RefPlayer) RefPlayer->AddGameplayTag(FGameplayTag::RequestGameplayTag(TEXT("State.Fishing.HoldIdle"),false));
}

void UMIAGA_Player_FishingBase::OnEndMoveToFishingPoint() {
    BP_PlayCastHook();
}

void UMIAGA_Player_FishingBase::GetCastStartLocationAndRotation(FVector& OutLocation, FRotator& OutRotation) const {
    if (!RefPlayer) return;
    OutLocation = RefPlayer->GetActorLocation();
    OutRotation = FRotator(0.f,(CastPointLocation - OutLocation).Rotation().Yaw,0.f);
}















