#include "MIAGA_Player_Sleep.h"
#include "MIAPlayerBase.h"
#include "MIACharacterStatus.h"
#include "MIAGameInstance.h"
#include "MIACauseOfDeath.h"
#include "LibFade.h"
#include "MIAAbilityTask_Tick.h"
#include "Abilities/Tasks/AbilityTask_PlayMontageAndWait.h"
#include "Components/SkeletalMeshComponent.h"
#include "Engine/World.h"

UMIAGA_Player_Sleep::UMIAGA_Player_Sleep() {
    this->bDisableFootIK = false;
    this->bWantUnequipHoldingItem = true;
    this->bWantEquipHoldingItem = true;
    this->bDisableMove = true;
    this->bForceCloseRingMenu = true;
    this->RiskOfAttackScale = 0.60f;
    this->SleepingWaitTimeBase = 2.00f;
    this->SleepingWaitTimePerHour = 1.00f;
    this->PlayingMontage = NULL;
    this->CurrentTask = NULL;
}

void UMIAGA_Player_Sleep::SleepingUI_OnFinishedInOut(bool bOut) {
}

void UMIAGA_Player_Sleep::OnTick(float deltaTime) {
    if (!(SleepHours > 0.f) || !RefPlayer || !RefPlayer->GetMesh() || !GetWorld()) return;
    const FName Sockets[] = { TEXT("PelvisSocket"), TEXT("FootSocketL"), TEXT("FootSocketR"), TEXT("@SphNorm") };
    const FCollisionQueryParams Query(TEXT("Sleep:LineTrace"), false, RefPlayer);
    FVector Total = FVector::ZeroVector;
    int32 Count = 0;
    for (FName Socket : Sockets) {
        const FVector Start = RefPlayer->GetMesh()->GetSocketLocation(Socket);
        FHitResult Hit;
        if (GetWorld()->LineTraceSingleByChannel(Hit, Start, Start - FVector(0.f, 0.f, 50.f), ECC_GameTraceChannel1, Query)) {
            Total += Hit.ImpactNormal;
            ++Count;
        }
    }
    if (Count) SleepFloorNormal = Total / static_cast<float>(Count);
    const FVector Up = FMath::Lerp(FVector::UpVector, SleepFloorNormal, SleepSlopeWeight);
    SleepFootIKWeight = 1.f - SleepSlopeWeight;
    const FRotator Goal = FRotationMatrix::MakeFromZX(Up, RefPlayer->GetActorForwardVector()).Rotator();
    RefPlayer->SetActorRotation(FMath::RInterpTo(RefPlayer->GetActorRotation(), Goal, deltaTime, 10.f));
}

void UMIAGA_Player_Sleep::OnPlayMontageFailed() {
    if (bSleepMontageFailed) return;
    bSleepMontageFailed = true;
    K2_EndAbility();
}

void UMIAGA_Player_Sleep::OnPlayMontageCompleted() {
    if (bSleepMontageComplete) return;
    bSleepMontageComplete = true;
    if (bSleepReturnPhase) {
        K2_EndAbility();
        return;
    }
    BP_SleepingUI_AnimIn();
    const float Wait = SleepHours * SleepingWaitTimePerHour + SleepingWaitTimeBase + 2.f;
    if (auto* Delay = UMIAAbilityTask_Tick::TickWithTimeLimit(this, NAME_None, Wait)) {
        Delay->OnExpired.AddDynamic(this, &UMIAGA_Player_Sleep::OnExpiredFadeOutWait);
        Delay->ReadyForActivation();
    }
}

void UMIAGA_Player_Sleep::OnExpiredResetWeatherWait() {
    if (RefPlayer) {
        if (auto* Game = Cast<UMIAGameInstance>(RefPlayer->GetGameInstance())) Game->bResetWeather = true;
    }
}

void UMIAGA_Player_Sleep::OnExpiredFadeOutWait() {
    if (!RefPlayer) return;
    if (bSleepDeathPending) {
        if (auto* Status = RefPlayer->StatusManager) Status->SetDamage(FMath::Max(0.f, Status->Life));
        FMIACauseOfDeath Cause;
        if (SleepAttackerId >= 0) {
            Cause.DeathType = EDeathType::ENEMY_ATTACK_IN_SLEEP;
            Cause.ID = SleepAttackerId;
        }
        RefPlayer->SetPreviewDeathCause(Cause);
        RefPlayer->AddGameplayTag(FGameplayTag::RequestGameplayTag(TEXT("State.Damage.Knockdown"), false));
        RefPlayer->BP_OnDied();
        K2_EndAbility();
        RefPlayer->TryActivateAbilityByTag(FGameplayTag::RequestGameplayTag(TEXT("State.Death.Dead"), false));
        return;
    }

    if (auto* Game = Cast<UMIAGameInstance>(RefPlayer->GetGameInstance())) {
        Game->AddAbyssTime(FMath::TruncToInt(SleepHours), 0);
        if (auto* Weather = UMIAAbilityTask_Tick::TickWithTimeLimit(this, NAME_None, 0.1f)) {
            Weather->OnExpired.AddDynamic(this, &UMIAGA_Player_Sleep::OnExpiredResetWeatherWait);
            Weather->ReadyForActivation();
        }
    }
    SleepAttackerId = INDEX_NONE;
    if (RefPlayer->StatusManager) {
        bSleepDeathPending = true;
        ULibFade::SetBlackOut(this, 2.f);
        if (auto* Delay = UMIAAbilityTask_Tick::TickWithTimeLimit(this, NAME_None, 2.f)) {
            Delay->OnExpired.AddDynamic(this, &UMIAGA_Player_Sleep::OnExpiredFadeOutWait);
            Delay->ReadyForActivation();
        }
        return;
    }

    BP_SleepingUI_AnimOut();
    bSleepReturnPhase = true;
    PlayNextSleepMontage();
}

void UMIAGA_Player_Sleep::SetSleepPreviewArgument(const FMIAExecAbilityArgument& Args) {
    SleepHours = Args.Vector.X;
    SleepChance = Args.Vector.Y * 0.01f;
    PlayMontageQueue.Add(NormalMontages.SleepToIdle);
    PlayMontageQueue.Add(NormalMontages.IdleToSleepLoop);
    PlayNextSleepMontage();
}

void UMIAGA_Player_Sleep::PlayNextSleepMontage() {
    if (!PlayMontageQueue.Num()) {
        K2_EndAbility();
        return;
    }
    if (CurrentTask && CurrentTask->IsActive()) CurrentTask->EndTask();
    PlayingMontage = PlayMontageQueue.Pop();
    if (!PlayingMontage || !GetCurrentActorInfo()) return;
    auto* NextMontage = UAbilityTask_PlayMontageAndWait::CreatePlayMontageAndWaitProxy(this, NAME_None, PlayingMontage);
    if (!NextMontage) { OnPlayMontageFailed(); return; }
    NextMontage->OnCompleted.AddDynamic(this, &UMIAGA_Player_Sleep::OnPlayMontageCompleted);
    NextMontage->OnBlendOut.AddDynamic(this, &UMIAGA_Player_Sleep::OnPlayMontageCompleted);
    NextMontage->OnInterrupted.AddDynamic(this, &UMIAGA_Player_Sleep::OnPlayMontageFailed);
    NextMontage->OnCancelled.AddDynamic(this, &UMIAGA_Player_Sleep::OnPlayMontageFailed);
    NextMontage->ReadyForActivation();
    CurrentTask = NextMontage;
    bSleepMontageComplete = false;
}
