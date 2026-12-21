#include "MIAPlayerBase.h"
#include "MIAAbnormalState.h"
#include "MIAAdjustMoveToComponent.h"
#include "MIABackPackComponent.h"
#include "MIABattleCutInCameraManager.h"
#include "MIACapsuleComponent.h"
#include "MIACharaCollisionComponent.h"
#include "MIACharacterStatus.h"
#include "MIACliffStaggerBackComponent.h"
#include "MIAClimbWallComponent.h"
#include "MIAGimmickInteractionComponent.h"
#include "MIAProjectileTrajectoryComponent.h"
#include "MIADatabaseFunctionLibrary.h"
#include "MIAGameInstance.h"
#include "MIACharacterBase.h"
#include "MIAModularCharacterComponent.h"
#include "MIARopeBase.h"
#include "MIAGimmickBase.h"
#include "Components/SceneComponent.h"
#include "MIABagInterface.h"
#include "MIACrawlArea.h"
#include "MIAAbilitySystemComponent.h"
#include "MIAAISupporterBase.h"
#include "MIAPlayerClimbInfoSet.h"
#include "MIAPlayerCliffStaggerBackInfoSet.h"
#include "MIAPlayerStumbleInfoSet.h"
#include "MIAPlayerMiscMontageInfoSet.h"
#include "MIAPlayerRopeInfoSet.h"
#include "MIAPlayerAbyssCursingDurationTimeInfoSet.h"
#include "MIACharacterBlueprintLibrary.h"
#include "Animation/BlendSpace.h"
#include "MIAHoldingItemManagerComponent.h"
#include "MIAHoldingItemBase.h"
#include "MIASetupItemManager.h"
#include "MIAFishingPointInterface.h"
#include "MIAKaginematsuInterface.h"
#include "MIAExecAbilityArgument.h"
#include "MIACableComponent.h"
#include "MIABlueprintLibrary.h"
#include "MIAHoldingItem_RangedWeaponBase.h"
#include "MIAAnimInstanceBase.h"
#include "Kismet/GameplayStatics.h"
#include "GameFramework/CharacterMovementComponent.h"
#include "Abilities/GameplayAbility.h"
#include "MIATPSCameraBase.h"
#include "MIASpringArmComponent.h"
#include "Camera/CameraComponent.h"
#include "Camera/PlayerCameraManager.h"
#include "GameFramework/PlayerController.h"
#include "MIAPlayerRangedWeaponAbilityInfoSet.h"
#include "MIAAbyssControllerInterface.h"
#include "MIAEventInterface.h"
#include "MIAAnimSeekerBase.h"
#include "MIASeekerLayeredBlendInfoSet.h"
#include "Animation/BlendSpace1D.h"
#include "Animation/AnimMontage.h"
#include "TimerManager.h"
#include "MIAGameplayAbility.h"

AMIAPlayerBase::AMIAPlayerBase(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer.SetDefaultSubobjectClass<UMIACapsuleComponent>(TEXT("CollisionCylinder"))) {
    const FProperty* p_CapsuleComponent = GetClass()->FindPropertyByName("CapsuleComponent");
    (*p_CapsuleComponent->ContainerPtrToValuePtr<UCapsuleComponent*>(this)) = (UCapsuleComponent*)RootComponent;
    this->ClimbWallComponent = CreateDefaultSubobject<UMIAClimbWallComponent>(TEXT("ClimbWallComponent"));
    this->CliffStaggerBackComponent = CreateDefaultSubobject<UMIACliffStaggerBackComponent>(TEXT("CliffStaggerBackComponent"));
    this->ProjectileTrajectoryComponent = CreateDefaultSubobject<UMIAProjectileTrajectoryComponent>(TEXT("ProjectileTrajectoryComponent"));
    this->BackpackComponent = CreateDefaultSubobject<UMIABackPackComponent>(TEXT("BackpackComponent"));
    this->BattleCutInCameraManager = CreateDefaultSubobject<UMIABattleCutInCameraManager>(TEXT("BattleCutInManager"));
    this->CharaCollisionComponent = CreateDefaultSubobject<UMIACharaCollisionComponent>(TEXT("CharaCollisionComponent"));
    this->AdjustMoveToComponent = CreateDefaultSubobject<UMIAAdjustMoveToComponent>(TEXT("AdjustMoveToComponent"));
    this->bPlayableCharacter = true;
    this->BaseLookUpRate = 60.00f;
    this->BaseTurnRate = 90.00f;
    this->RightLeverPower = 2.00f;
    this->bLeftLeverUpDown = false;
    this->bLeftLeverAxisByActorRotation = false;
    this->IsL2R3ButtonOn = false;
    this->IsR3ButtonToggle = false;
    this->CrouchingCapsuleHalfHeight = 30.00f;
    this->FallDamageScale = 1.00f;
    this->FallDamageMinDist = 5.00f;
    this->RisingLoadDecreaseRate = 4.00f;
    this->ClimbInfoSet = NULL;
    this->RopeInfoSet = NULL;
    this->CliffStaggerBackInfoSet = NULL;
    this->StumbleInfoSet = NULL;
    this->AbyssCursingMontageInfoSet = NULL;
    this->MiscMontageInfoSet = NULL;
    this->DetrimentalEffectInfoSet = NULL;
    this->AbyssCursingDurationTimeInfoSet = NULL;
    this->VibrationInfoSet = NULL;
    this->DetrimentalEffectManager = CreateDefaultSubobject<UMIAAbnormalState>(TEXT("DetrimentalEffectManager"));
    this->StatusManager = CreateDefaultSubobject<UMIACharacterStatus>(TEXT("StatusManager"));
    this->GenericPartsMeshSourceDataSet = NULL;
    this->NamedPartsMeshSourceDataSet = NULL;
    this->RangedWeaponAbilityInfoSet = NULL;
    this->StaminaParamSet = NULL;
    this->RopeActorClass = NULL;
    this->RopeSwingHelper = NULL;
    this->BattleCutInCameraParamSet = NULL;
    this->BoringTimerRateMin = 3.00f;
    this->BoringTimerRateMax = 3.00f;
    this->ButtonPressTwiceInterval = 0.20f;
    this->ButtonLongPressTime = 0.30f;
    this->CameraXAxisSensitivityScaleMin = 0.50f;
    this->CameraXAxisSensitivityScaleMax = 1.50f;
    this->CameraYAxisSensitivityScaleMin = 0.50f;
    this->CameraYAxisSensitivityScaleMax = 1.50f;
    this->MouseSensitivityScaleMin = 0.50f;
    this->MouseSensitivityScaleMax = 1.50f;
    this->BackpackItemId = 0;
    this->SpawnType = EMIAPlayerSpawnType::Default;
    this->CannotAddItemReason = -1;
    this->bMontageCancelByJump = false;
    this->bMontageCancelByAttack = false;
    this->bMontageCancelByLever = false;
    this->bMontageCancelByCombo = false;
    this->MontageCancelBlendOutTime = 0.10f;
    this->IsOffLedge = false;
    this->EquipHoldingItemGAClass = NULL;
    this->FishingGAClass = NULL;
    this->EvadeGAClass = NULL;
    this->JumpLoopGAClass = NULL;
    this->ClimbWallGAClass = NULL;
    this->ClimbWallMantleDownGAClass = NULL;
    this->ClimbWallAttackGAClass = NULL;
    this->RopeAttackGAClass = NULL;
    this->ComboAttackGAClass = NULL;
    this->SlidingGAClass = NULL;
    this->LightGAClass = NULL;
    this->LockOnGAClass = NULL;
    this->BoringGAClass = NULL;
    this->AbyssCurseGAClass = NULL;
    this->GimmickInteraction = CreateDefaultSubobject<UMIAGimmickInteractionComponent>(TEXT("GimmickInteraction"));
    this->RopeActor = NULL;
}

void AMIAPlayerBase::UpdateAbyssCurseDuration() {
    if (!StatusManager || !AbyssCursingDurationTimeInfoSet) return;
    const auto& Times = *AbyssCursingDurationTimeInfoSet;
    const TArray<float>* Values = &Times.RedWhistleDurationTimes;
    switch (static_cast<int32>(StatusManager->Attribute.Whistle)) {
    case 3: Values = &Times.BlueWhistleDurationTimes; break;
    case 4: Values = &Times.MoonWhistleDurationTimes; break;
    case 5: Values = &Times.BlackWhistleDurationTimes; break;
    case 6: Values = &Times.WhiteWhistleDurationTimes; break;
    default: break;
    }
    const int32 Level = UMIACharacterBlueprintLibrary::GetAbyssCurseLevel();
    if (Values->IsValidIndex(Level)) StatusManager->SetRisingLoadOccurTime((*Values)[Level]);
}

void AMIAPlayerBase::StopGimmickInteraction() {
    if (GimmickInteraction) {
        bool bBusy = false;
        GimmickInteraction->StopInteraction(bBusy);
    }
}

void AMIAPlayerBase::StartPlay() {
    if (!GimmickInteraction || !GetWorld()) return;
    TArray<AActor*> Candidates;
    UGameplayStatics::GetAllActorsWithTag(this, TEXT("Gimmick"), Candidates);
    for (AActor* Actor : Candidates) {
        auto* Gimmick = Cast<AMIAGimmickBase>(Actor);
        if (Gimmick && Gimmick->IsInteractable(EGimmickInput::Any)) GimmickInteraction->AppendInitialGimmick(Gimmick);
    }
}

void AMIAPlayerBase::SetupRope(int32 ropeId) {
    if (RopeActor) RopeActor->Setup(ropeId > 0);
    if (ropeId <= 0) return;
    auto* Manager = UMIASetupItemManager::GetSetupItemManager();
    auto* Game = UMIAGameInstance::GetGameInstance();
    auto* Anchor = RopeInteractingGimmick.Get();
    if (!Manager || !Game || !Anchor || IsSetupRope(Anchor)) return;
    const int32 Index = RopeActorIndex(Anchor);
    if (Index == INDEX_NONE) return;
    const int32 MapNo = Game->PlayMapNo;
    Manager->RopeInfos.RemoveAll([MapNo, Index](const FMIASetupItemInfo& Info) {
        return Info.SetupMapNo == MapNo && Info.SetupActorIndex == Index;
    });
    FMIASetupItemInfo& Entry = Manager->RopeInfos.AddDefaulted_GetRef();
    Entry.SetupItemId = ropeId;
    Entry.SetupMapNo = MapNo;
    Entry.SetupActorIndex = Index;
    int32 Hour = 0, Minute = 0;
    Game->GetAbyssTime(Hour, Minute);
    Entry.SetupTime = float(Hour * 300 + Minute * 5);
}

void AMIAPlayerBase::SetRopeInteractingGimmick(AMIAGimmickBase* Gimmick) {
}

void AMIAPlayerBase::SetGenericPurposeInteger(int32 idx, int32 Val) {
    if (GenericPurposIntegers.IsValidIndex(idx)) GenericPurposIntegers[idx] = Val;
}

void AMIAPlayerBase::ResetTPSCamrera() {
    auto* PC = GetController();
    auto* Camera = PC ? Cast<AMIATPSCameraBase>(PC->GetViewTarget()) : nullptr;
    if (!Camera) return;
    const auto& Follow = Camera->FollowCameraParam;
    if (Camera->CameraComponent) {
        Camera->CameraComponent->SetRelativeLocation(Follow.Location);
        Camera->CameraComponent->SetFieldOfView(Follow.FOV);
    }
    auto* Pawn = UGameplayStatics::GetPlayerPawn(this, 0);
    if (Pawn) {
        auto* PlayerController = Cast<APlayerController>(Pawn->GetController());
        if (PlayerController && PlayerController->PlayerCameraManager) {
            PlayerController->PlayerCameraManager->ViewPitchMin = Follow.ViewPitchMin;
            PlayerController->PlayerCameraManager->ViewPitchMax = Follow.ViewPitchMax;
        }
        Camera->SetActorLocationAndRotation(Pawn->GetActorLocation(), Pawn->GetViewRotation());
    }
    if (Camera->SpringArmComponent) Camera->SpringArmComponent->bDoCollisionTest = true;
}

void AMIAPlayerBase::RemoveRope(bool bImmediate) {
    const auto Caught = PlayerTag(TEXT("Flag.Player.Rope.Catched"));
    if (bImmediate && HasGameplayTag(Caught)) {
        RemoveGameplayTag(Caught);
        if (RopeActor) {
            RopeActor->bGrabbed = false;
            RopeActor->OnReleaseRope();
        }
    }
    RemoveGameplayTag(Caught);
    if (RopeActor) {
        RopeActor->Remove(bImmediate);
        if (bImmediate) UMIABlueprintLibrary::SetActorDisabled(RopeActor, true);
    }
    auto* Anchor = RopeInteractingGimmick.Get();
    if (!Anchor || !Anchor->GetClass()->ImplementsInterface(UMIAKaginematsuInterface::StaticClass())) return;
    IMIAKaginematsuInterface::Execute_Cleanup(Anchor);
    auto* Manager = UMIASetupItemManager::GetSetupItemManager();
    const auto* Game = UMIAGameInstance::GetGameInstance();
    if (!Manager || !Game || !IsSetupRope(Anchor)) return;
    const int32 ActorIndex = RopeActorIndex(Anchor);
    if (ActorIndex == INDEX_NONE) return;
    const int32 Match = Manager->RopeInfos.IndexOfByPredicate([Game, ActorIndex](const FMIASetupItemInfo& Entry) {
        return Entry.SetupMapNo == Game->PlayMapNo && Entry.SetupActorIndex == ActorIndex;
    });
    if (Match == INDEX_NONE) return;
    const int32 Id = Manager->RopeInfos[Match].SetupItemId;
    Manager->RopeInfos.RemoveAt(Match);
    if (Id > 0) AddItem(Id, 1);
}

void AMIAPlayerBase::ReleaseRope(bool bWantAutoRetrieveRope) {
    if (RopeActor) {
        RopeActor->SetActorEnableCollision(false);
        RopeActor->SetActorHiddenInGame(true);
        if (bWantAutoRetrieveRope) RopeActor->DetachFromActor(FDetachmentTransformRules::KeepWorldTransform);
    }
    RopeInteractingGimmick.Reset();
    RopeActor = nullptr;
}

void AMIAPlayerBase::RecoveryByItemId(int32 ItemId) {
    if (!StatusManager) return;
    const bool bWasNearDeath = GetHealth() <= GetMaxHealth() * NearDeathRate;
    FMIAItem Item;
    Item.ID = ItemId;
    Item.Num = 1;
    Item.Work = INDEX_NONE;
    Item.EquipWork = 0;
    StatusManager->RecoveryItem(Item);
    BP_OnRecoveryHealth();
    if (bWasNearDeath && GetHealth() > GetMaxHealth() * NearDeathRate) BP_OnNearDeathEnd();
}

void AMIAPlayerBase::RecoveryByCurrentHoldingItem() {
    if (!StatusManager) return;
    FMIAItem Item, Setting;
    StatusManager->GetSelectWeapon(Item, Setting);
    RecoveryByItemId(Item.ID);
}

void AMIAPlayerBase::OnWetPants(bool bStart) {
    const auto Tag = FGameplayTag::RequestGameplayTag(TEXT("Flag.Player.WetPants"), false);
    if (bStart) TryActivateAbilityByTag(Tag);
    else if (AbilitySystemComponent) AbilitySystemComponent->BP_CancelAbility(Tag);
}

void AMIAPlayerBase::OnUpdateLifeGauge(float Life) {
}

void AMIAPlayerBase::OnTriggeredRisingLoad(bool bFlag) {
    if (bFlag) {
        OnAbyssCursedDelegate.Broadcast();
        if (AbilitySystemComponent) {
            AbilitySystemComponent->BP_CancelAbility(PlayerTag(TEXT("Flag.Player.AbyssCurseWarning")));
            AbilitySystemComponent->MIA_TryActivateAbilityByClass(AbyssCurseGAClass, true);
        }
    } else {
        FGameplayEventData Payload;
        Payload.EventTag = PlayerTag(TEXT("State.AbyssCursing"));
        Payload.EventMagnitude = 0.75f;
        IMIAEventInterface::Execute_SendEvent(this, PlayerTag(TEXT("Event.End")), Payload);
    }
}

void AMIAPlayerBase::OnStarving() {
    if (StatusManager && !HasGameplayTag(PlayerTag(TEXT("DetrimentalEffect.Player.Starving")))) {
        PreviewStarvationStamina = StatusManager->GetSubGaugeValue(ECharaStatusKind::CSK_Stamina);
    }
}

void AMIAPlayerBase::OnStartTutorial(int32 tutorialId) {
    bPreviewTutorialActive = true;
    PreviewTutorialId = tutorialId;
    RefreshAfterPause();
}

void AMIAPlayerBase::OnSignOfRisingLoad(int32 Step) {
    const auto Warning = PlayerTag(TEXT("Flag.Player.AbyssCurseWarning"));
    if (Step == 0) {
        if (AbilitySystemComponent) AbilitySystemComponent->BP_CancelAbility(Warning);
    } else if (!HasGameplayTag(Warning)) {
        bPreviewAbyssWarning = true;
        FMIAExecAbilityArgument Args;
        Args.Integer0 = Step;
        TryActivateAbilityByTagWithArgument(Warning, Args);
    }
}

void AMIAPlayerBase::OnSetSettingIndex(int32 prevId, int32 newId, EItemKind itemKind) {
    if (prevId <= 0) return;
    const auto Held = GetCurrentHoldingItemTag();
    if (!Held.MatchesTag(PlayerTag(TEXT("Item.Weapon.Ranged")))) return;
    const auto Reload = PlayerTag(TEXT("Action.Reload"));
    if (HasGameplayTag(Reload) && AbilitySystemComponent) AbilitySystemComponent->BP_CancelAbility(Reload);
    const auto* Info = RangedWeaponAbilityInfoSet ? RangedWeaponAbilityInfoSet->Infos.Find(Held) : nullptr;
    if (!Info || !Info->ReloadAbilityTag.IsValid()) return;
    FMIAExecAbilityArgument Args;
    Args.Integer0 = newId;
    Args.Integer1 = prevId;
    TryActivateAbilityByTagWithArgument(Info->ReloadAbilityTag, Args);
}

void AMIAPlayerBase::OnRopeClimbStart() {
}

void AMIAPlayerBase::OnRopeClimbEnd() {
}

void AMIAPlayerBase::OnRemovedSkill(int32 skillId) {
}

void AMIAPlayerBase::OnReleasedSkill(int32 skillId) {
    if (skillId < 46 || skillId > 54 || !ModularCharacterComponent || !StatusManager) return;
    const int32 CurrentId = ModularCharacterComponent->GetPartsId(EMIAPartsMeshType::Backpack);
    const int32 DesiredId = ResolveBackpackForSkills();
    if (CurrentId == DesiredId) return;
    BackpackItemId = DesiredId;
    ModularCharacterComponent->BP_SyncChangeCostumeById(ECostumePart::CPK_Rucksack, DesiredId);
}

void AMIAPlayerBase::OnLevelLoaded() {
    if (IsRegPlayerMode()) return;
    const auto* Game = UMIAGameInstance::GetGameInstance();
    if (Game && Game->IsOrthMap()) return;
    bEquippingBackpack = true;
    const int32 DesiredId = ResolveBackpackForSkills();
    if (ModularCharacterComponent) {
        const int32 CurrentId = ModularCharacterComponent->GetPartsId(EMIAPartsMeshType::Backpack);
        if (CurrentId > 0) BackpackItemId = CurrentId;
        if (DesiredId != 3801) BackpackItemId = DesiredId;
        ModularCharacterComponent->BP_SyncChangeCostumeById(ECostumePart::CPK_Rucksack, BackpackItemId);
        ModularCharacterComponent->SetVisibilityParts(EMIAPartsMeshVisibilityPartsType::Backpack, true);
    }
    OnChangeEquippingBackpackDelegate.Broadcast(bEquippingBackpack);
}

void AMIAPlayerBase::OnEnterCliffEdge(bool bJumpOff) {
}

void AMIAPlayerBase::OnEndTutorial() {
    bPreviewTutorialActive = false;
    PreviewTutorialId = 0;
    const auto Ring = PlayerTag(TEXT("Flag.Player.OpeningRingMenu"));
    if (!HasGameplayTag(Ring)) return;
    if (AbilitySystemComponent) AbilitySystemComponent->BP_CancelAbility(Ring);
    auto* PC = GetController();
    if (PC && PC->GetClass()->ImplementsInterface(UMIAAbyssControllerInterface::StaticClass())) {
        IMIAAbyssControllerInterface::Execute_ForceCloseRingMenu(PC);
        OnClosedRingMenuDelegate.Broadcast();
    }
}

void AMIAPlayerBase::OnDetrimentalEffectChangeState() {
    if (!DetrimentalEffectManager) return;
    const auto Reconcile = [this](EAbnormalState State, const TCHAR* EffectName) {
        const auto Effect = PlayerTag(EffectName);
        const bool bPresent = HasGameplayTag(Effect);
        const bool bActive = DetrimentalEffectManager->IsAbnormalState(State);
        if (bPresent == bActive) return;
        if (bActive) {
            BP_OnDetrimentalEffectAdd(State);
            OnDetrimentalEffectAddDelegate.Broadcast(State);
            if (Effect.IsValid()) TryActivateAbilityByTag(Effect);
        } else {
            BP_OnDetrimentalEffectRemove(State);
            OnDetrimentalEffectRemoveDelegate.Broadcast(State);
            if (Effect.IsValid() && AbilitySystemComponent) AbilitySystemComponent->BP_CancelAbility(Effect);
        }
    };
    Reconcile(EAbnormalState::AS_ArmInjury, TEXT("DetrimentalEffect.Player.Injured.Arm"));
    Reconcile(EAbnormalState::AS_LegInjury, TEXT("DetrimentalEffect.Player.Injured.Leg"));
    Reconcile(EAbnormalState::AS_BluePoison, TEXT("DetrimentalEffect.Player.Poison.Blue"));
    Reconcile(EAbnormalState::AS_RedPoison, TEXT("DetrimentalEffect.Player.Poison.Red"));
    Reconcile(EAbnormalState::AS_TamaPoison, TEXT("DetrimentalEffect.Player.Poison.Tama"));
    Reconcile(EAbnormalState::AS_Numbness, TEXT("DetrimentalEffect.Player.Paralyze"));
}

void AMIAPlayerBase::OnDetachedHoldingItem(const FMIAHoldingItemInfo& prevItemInfo) {
    const auto Held = prevItemInfo.ItemTag;
    FGameplayTag AimTag;
    if (Held.MatchesTag(PlayerTag(TEXT("Item.Weapon.Ranged.Handgun")))) AimTag = PlayerTag(TEXT("Flag.Player.AimOffset.Handgun"));
    else if (Held.MatchesTag(PlayerTag(TEXT("Item.Weapon.Ranged.Bow")))) AimTag = PlayerTag(TEXT("Flag.Player.AimOffset.Bow"));
    else return;
    if (AbilitySystemComponent) AbilitySystemComponent->BP_CancelAbility(AimTag);
}

void AMIAPlayerBase::OnDeleteParty(AMIACharacterBase* chara) {
    const auto* Candidate = Cast<AMIAAISupporterBase>(chara);
    if (Candidate && Candidate->CharaID >= 20 && Candidate->CharaID <= 29) {
        RefSupporterReg.Reset();
    }
}

void AMIAPlayerBase::OnDeepWaterSurfaceOut() {
    const auto* PC = Cast<APlayerController>(GetController());
    auto* Camera = PC ? Cast<AMIATPSCameraBase>(PC->GetViewTarget()) : nullptr;
    if (!Camera || !Camera->SpringArmComponent) return;
    Camera->SpringArmComponent->TargetOffset -= DeepWaterCameraOffset;
    DeepWaterCameraOffset = FVector::ZeroVector;
}

void AMIAPlayerBase::OnDeepWaterSurfaceIn(FVector surfaceLoc) {
    const auto* PC = Cast<APlayerController>(GetController());
    auto* Camera = PC ? Cast<AMIATPSCameraBase>(PC->GetViewTarget()) : nullptr;
    auto* Arm = Camera ? Camera->SpringArmComponent : nullptr;
    if (!Arm || !GetCapsuleComponent()) return;
    const float Offset = GetActorLocation().Z - Arm->ProbeSize < surfaceLoc.Z ? GetCapsuleComponent()->GetUnscaledCapsuleHalfHeight() : 0.f;
    Arm->TargetOffset -= DeepWaterCameraOffset;
    DeepWaterCameraOffset = FVector(0.f, 0.f, Offset);
    Arm->TargetOffset += DeepWaterCameraOffset;
}

void AMIAPlayerBase::OnCompletedGeneratePartsMesh() {
    const auto* Game = UMIAGameInstance::GetGameInstance();
    const auto Gender = ModularCharacterComponent && ModularCharacterComponent->bDefaultConstruction
        ? ModularCharacterComponent->DefaultAppearance.Gender : (Game ? Game->PlayerAttribute.Appearance.Gender : EGender::ECG_Male);
    if (LayeredBlendInfoSet) {
        auto& Loaded = LoadedLayeredBlendInfo.LoadedLayeredBlend;
        Loaded.Reset();
        for (const auto& Pair : LayeredBlendInfoSet->Infos) {
            const auto& Row = Pair.Value.Normal;
            const auto& Sub = Gender == EGender::ECG_Female ? Row.SubInfoF : Row.SubInfoM;
            auto& Blend = Loaded.FindOrAdd(Pair.Key);
            Blend.Montage = Row.Montage;
            Blend.BlendType = Row.LayeredBlendType;
            Blend.IdleBS = Sub.IdleBS1D.LoadSynchronous();
            Blend.IdleWalkBS = Sub.IdleWalkBS.LoadSynchronous();
            Blend.IdleRunBS = Sub.IdleRunBS.LoadSynchronous();
            Blend.IdleOverweightBS = Sub.IdleOverweightBS.LoadSynchronous();
            Blend.BoringIdle = Sub.BoringIdle.LoadSynchronous();
        }
        for (const auto& Pair : LayeredBlendInfoSet->SimilarInfos) {
            if (const auto* Match = Loaded.Find(Pair.Value.SimilarTag)) {
                const auto Copy = *Match;
                Loaded.Add(Pair.Key, Copy);
            }
        }
    }
    auto* Animation = GetMesh() ? Cast<UMIAAnimSeekerBase>(GetMesh()->GetAnimInstance()) : nullptr;
    if (Animation) {
        const auto* Held = HoldingItemManagerComponent ? HoldingItemManagerComponent->GetEquippedRow() : nullptr;
        const FMIAHoldingItemInfo Current = Held ? *Held : FMIAHoldingItemInfo();
        Animation->OnAttachedHoldingItem(Current, Current);
    }
    OnCompletedGeneratePartsMeshDelegate.Broadcast();
}

void AMIAPlayerBase::OnClosedDebugMenu() {
    OnSkillStateChangedDelegate.Broadcast(0, false);
    RefreshAfterPause();
    OnClosedDebugMenuDelegate.Broadcast();
    if (StatusManager) StatusManager->UpdateAllSettingItemList();
}

void AMIAPlayerBase::OnAttachedHoldingItem(const FMIAHoldingItemInfo& currentItemInfo, const FMIAHoldingItemInfo& prevItemInfo) {
    const auto Held = currentItemInfo.ItemTag;
    FGameplayTag AimTag;
    if (Held.MatchesTag(PlayerTag(TEXT("Item.Weapon.Ranged.Handgun")))) AimTag = PlayerTag(TEXT("Flag.Player.AimOffset.Handgun"));
    else if (Held.MatchesTag(PlayerTag(TEXT("Item.Weapon.Ranged.Bow")))) AimTag = PlayerTag(TEXT("Flag.Player.AimOffset.Bow"));
    else return;
    TryActivateAbilityByTag(AimTag);
}

void AMIAPlayerBase::OnAilmentChangeState(ESettingMotionKind Motion) {
    if (Motion == ESettingMotionKind::SMK_Fatigue) return;
    for (auto* Effect : {TEXT("DetrimentalEffect.Player.Fatigue"), TEXT("DetrimentalEffect.Player.Hot"), TEXT("DetrimentalEffect.Player.Cold")}) {
        RemoveGameplayTag(PlayerTag(Effect));
    }
    if (Motion == ESettingMotionKind::SMK_Hot) AddGameplayTag(PlayerTag(TEXT("DetrimentalEffect.Player.Hot")));
    if (Motion == ESettingMotionKind::SMK_Trembling) AddGameplayTag(PlayerTag(TEXT("DetrimentalEffect.Player.Cold")));
    if (GetCurrentHoldingItemTag() == PlayerTag(TEXT("Item.Weapon.Empty"))) OnAilmentChangeStateDelegate.Broadcast();
}

void AMIAPlayerBase::OnAddParty(AMIACharacterBase* chara) {
    const auto* Candidate = Cast<AMIAAISupporterBase>(chara);
    if (Candidate && Candidate->CharaID >= 20 && Candidate->CharaID <= 29) {
        RefSupporterReg = chara;
    }
}

void AMIAPlayerBase::MontageCancel_MontageStop(bool bCancel) {
    if (bCancel && RefAnimInstance && MontageCancelMontage.IsValid()) {
        RefAnimInstance->Montage_Stop(MontageCancelBlendOutTime, MontageCancelMontage.Get());
    }
}

bool AMIAPlayerBase::IsWearingRoomwear() const {
    return ModularCharacterComponent && ModularCharacterComponent->bRoomwear;
}

bool AMIAPlayerBase::IsSetupRope(AActor* CheckGimmick) const {
    if (IsRopeInteractingGimmickRopeVine()) return RopeActor && RopeActor->AttachComponent;
    const auto* Manager = UMIASetupItemManager::GetSetupItemManager();
    const auto* Game = UMIAGameInstance::GetGameInstance();
    if (!Manager || !Game) return false;
    const int32 ActorIndex = RopeActorIndex(Cast<AMIAGimmickBase>(CheckGimmick));
    if (ActorIndex == INDEX_NONE) return false;
    for (const auto& Info : Manager->RopeInfos) {
        if (Info.SetupMapNo == Game->PlayMapNo && Info.SetupActorIndex == ActorIndex) return true;
    }
    return false;
}

bool AMIAPlayerBase::IsRopeInteractingGimmickRopeVine() const {
    const auto* Gimmick = RopeInteractingGimmick.Get();
    return Gimmick && Gimmick->GetGimmickTags().HasTag(PlayerTag(TEXT("Gimmick.RopeVine")));
}

bool AMIAPlayerBase::IsRopeInteractingGimmick(AActor* CheckGimmick) const {
    return RopeInteractingGimmick.IsValid();
}

bool AMIAPlayerBase::IsInSafeHouse() const {
    return HasGameplayTag(FGameplayTag::RequestGameplayTag(TEXT("Flag.IsInSafeHouse"), false));
}

void AMIAPlayerBase::InterpCapsuleRadius(float newRadius, float Duration) {
    if (!HasActorBegunPlay() || !IsValid(this) || IsActorBeingDestroyed() || !GetWorld() || !GetCapsuleComponent()) return;
    RadiusFrom = GetCapsuleComponent()->GetUnscaledCapsuleRadius();
    RadiusTo = newRadius;
    RadiusElapsed = 0.f;
    RadiusDuration = FMath::IsNearlyZero(Duration, SMALL_NUMBER) ? 0.f : Duration;
    GetWorldTimerManager().SetTimer(CapsuleRadiusTimer, this, &AMIAPlayerBase::AdvanceCapsuleRadius, .05f, true);
}

void AMIAPlayerBase::HydrationByCurrentHoldingItem() {
    if (StatusManager && HoldingItemManagerComponent && HoldingItemManagerComponent->CurrentHoldingItem) BP_OnHydration();
}

bool AMIAPlayerBase::HasRope() {
    return HasItem(FGameplayTag::RequestGameplayTag(TEXT("Item.Device.Rope"), false), true, true);
}

bool AMIAPlayerBase::HasItemKind(EItemKind itemKind, bool bCheckRingSlot, bool bCheckBackpack) {
    return ExpandHasItemKind(itemKind, INDEX_NONE, bCheckRingSlot, bCheckBackpack);
}

bool AMIAPlayerBase::HasItemId(int32 ItemId, bool bCheckRingSlot, bool bCheckBackpack, bool bCheckImportant) {
    if (bCheckRingSlot && StatusManager && StatusManager->Attribute.EquipItem.AttachItemIds.Contains(ItemId)) return true;
    if (bCheckBackpack && BackpackComponent && BackpackComponent->BackPack.Units(ItemId)>0) return true;
    const auto* Game = UMIAGameInstance::GetGameInstance();
    return bCheckImportant && Game && Game->ImportantBag.Units(ItemId)>0;
}

bool AMIAPlayerBase::HasItem(const FGameplayTag& ItemTag, bool bCheckRingSlot, bool bCheckBackpack) {
    const FName TagName = ItemTag.GetTagName();
    EItemKind Kind = EItemKind::IK_Not;
    if (TagName == TEXT("Item.Device.Rope")) Kind = EItemKind::IK_Rope;
    else if (TagName == TEXT("Item.Device.Haken")) Kind = EItemKind::IK_Haken;
    else if (TagName == TEXT("Item.Device.FishingRod")) Kind = EItemKind::IK_FishingRod;
    else if (TagName == TEXT("Item.Consumable.Bait")) Kind = EItemKind::IK_FishingBait;
    if (Kind != EItemKind::IK_Not) return HasItemKind(Kind, bCheckRingSlot, bCheckBackpack);

    const int32 Id = IMIAPlayerInterface::Execute_GetItemIdByTag(this, ItemTag);
    if (!Id) return false;
    if (bCheckRingSlot && StatusManager && StatusManager->CanUseRingItemById(Id)) return true;
    return bCheckBackpack && BackpackComponent && BackpackComponent->GetClass()->ImplementsInterface(UMIABagInterface::StaticClass())
        && IMIABagInterface::Execute_IsHaveItem(BackpackComponent, Id);
}

bool AMIAPlayerBase::HasAllItems(const FGameplayTagContainer& itemTags, bool bCheckRingSlot, bool bCheckBackpack) {
    for (const FGameplayTag& Tag : itemTags) {
        if (!HasItem(Tag, bCheckRingSlot, bCheckBackpack)) return false;
    }
    return true;
}

AMIAAISupporterBase* AMIAPlayerBase::GetSupporterReg() const {
    return Cast<AMIAAISupporterBase>(RefSupporterReg.Get());
}

UAnimMontage* AMIAPlayerBase::GetRopeMontage(const EMIAPlayerRopeMontageType& Type) const {
    if (!RopeInfoSet) return nullptr;
    switch (Type) {
    case EMIAPlayerRopeMontageType::StartTop: return RopeInfoSet->Info.StartTopMontage;
    case EMIAPlayerRopeMontageType::StartBottom: return RopeInfoSet->Info.StartBottomMontage;
    case EMIAPlayerRopeMontageType::AirStartBottom: return RopeInfoSet->Info.AirStartBottomMontage;
    case EMIAPlayerRopeMontageType::EndTop: return RopeInfoSet->Info.EndTopMontage;
    case EMIAPlayerRopeMontageType::EndBottom: return RopeInfoSet->Info.EndBottomMontage;
    case EMIAPlayerRopeMontageType::AirEndBottom: return RopeInfoSet->Info.AirEndBottomMontage;
    case EMIAPlayerRopeMontageType::SetRope: return RopeInfoSet->Info.SetRopeMontage;
    case EMIAPlayerRopeMontageType::RemoveRopeTop: return RopeInfoSet->Info.RemoveRopeTopMontage;
    case EMIAPlayerRopeMontageType::RemoveRopeBottom: return RopeInfoSet->Info.RemoveRopeBottomMontage;
    case EMIAPlayerRopeMontageType::JumpFastDownWall: return RopeInfoSet->Info.JumpFastDownWallMontage;
    case EMIAPlayerRopeMontageType::JumpFastDownAir: return RopeInfoSet->Info.JumpFastDownAirMontage;
    case EMIAPlayerRopeMontageType::JumpHop: return RopeInfoSet->Info.JumpHopMontage;
    default: return nullptr;
    }
}

AMIAGimmickBase* AMIAPlayerBase::GetRopeInteractingGimmick() const {
    return NULL;
}

AMIARopeBase* AMIAPlayerBase::GetRopeActor() const {
    return RopeActor;
}

UAnimMontage* AMIAPlayerBase::GetMiscMontage(const FGameplayTag& keyTag) const {
    return MiscMontageInfoSet ? MiscMontageInfoSet->Montages.FindRef(keyTag) : nullptr;
}

FVector AMIAPlayerBase::GetLastInputMoveVector() const {
    return GetLastMovementInputVector();
}

TArray<FMIAListItem> AMIAPlayerBase::GetItemListOfKind(const EItemKind InKind) {
    if (!BackpackComponent || !BackpackComponent->GetClass()->ImplementsInterface(UMIABagInterface::StaticClass())) return {};
    auto Result = IMIABagInterface::Execute_GetItemListOfKind(BackpackComponent, InKind);
    Result.Sort([](const FMIAListItem& A, const FMIAListItem& B) {
        if (A.Item.ID > 0 && B.Item.ID > 0) {
            const auto Left = UMIADatabaseFunctionLibrary::GetMIAItemInfomation(A.Item.ID);
            const auto Right = UMIADatabaseFunctionLibrary::GetMIAItemInfomation(B.Item.ID);
            if (Left.ID && Right.ID && Left.Weight != Right.Weight) return Left.Weight > Right.Weight;
        }
        const auto Rank = [](EStorageSite Site) {
            return Site == EStorageSite::SS_Backpack ? 0 : Site == EStorageSite::SS_Equip ? 1 : 2;
        };
        if (Rank(A.Site) != Rank(B.Site)) return Rank(A.Site) < Rank(B.Site);
        return A.Index < B.Index;
    });
    return Result;
}

int32 AMIAPlayerBase::GetHasItemIdNum(int32 ItemId) {
    if (!BackpackComponent || !BackpackComponent->GetClass()->ImplementsInterface(UMIABagInterface::StaticClass())) return 0;
    return IMIABagInterface::Execute_GetHaveItemNumExcEqWork(BackpackComponent, ItemId);
}

int32 AMIAPlayerBase::GetGenericPurposeInteger(int32 idx) const {
    return GenericPurposIntegers.IsValidIndex(idx) ? GenericPurposIntegers[idx] : 0;
}

UAnimMontage* AMIAPlayerBase::GetCurrentStumbleMontage() const {
    if (!StumbleInfoSet) return nullptr;
    FGameplayTag Key = GetCurrentHoldingItemTag();
    if (const auto* Alias = StumbleInfoSet->SimilarInfos.Find(Key)) Key = Alias->SimilarTag;
    const auto* Row = StumbleInfoSet->Infos.Find(Key);
    return Row ? Row->Normal.Montage : nullptr;
}

FMIAHoldingItemPutInfo AMIAPlayerBase::GetCurrentHoldingItemPutInfo() const {
    const auto* Row = HoldingItemManagerComponent ? HoldingItemManagerComponent->GetEquippedRow() : nullptr;
    return Row ? Row->PutInfo : FMIAHoldingItemPutInfo{};
}

FMIAHoldingItemButtonActionInfo AMIAPlayerBase::GetCurrentHoldingItemButtonActionInfo() const {
    const auto* Row = HoldingItemManagerComponent ? HoldingItemManagerComponent->GetEquippedRow() : nullptr;
    return Row ? Row->ButtonInfo : FMIAHoldingItemButtonActionInfo{};
}

UAnimSequence* AMIAPlayerBase::GetClimbUsingItemIdleAnim(const FGameplayTag& ItemTag, const EMIAPlayerClimbType& Type) const {
    if (!ClimbInfoSet) return nullptr;
    const FMIAPlayerClimbInfo* Row = ClimbInfoSet->Infos.Find(ItemTag);
    for (FGameplayTag ParentTag = ItemTag.RequestDirectParent(); !Row && ParentTag.IsValid(); ParentTag = ParentTag.RequestDirectParent()) {
        Row = ClimbInfoSet->Infos.Find(ParentTag);
    }
    if (!Row) return nullptr;

    if (Type == EMIAPlayerClimbType::Roping) return Row->Roping_UsingItem_IdleAnim;
    if (Type == EMIAPlayerClimbType::RopingAir) return Row->RopingAir_UsingItem_IdleAnim;
    return nullptr;
}

UBlendSpaceBase* AMIAPlayerBase::GetClimbMoveBlendSpace(const FGameplayTag& ItemTag, const EMIAPlayerClimbType& Type) const {
    if (!ClimbInfoSet) return nullptr;
    const FMIAPlayerClimbInfo* Row = ClimbInfoSet->Infos.Find(ItemTag);
    for (FGameplayTag ParentTag = ItemTag.RequestDirectParent(); !Row && ParentTag.IsValid(); ParentTag = ParentTag.RequestDirectParent()) {
        Row = ClimbInfoSet->Infos.Find(ParentTag);
    }
    if (!Row) return nullptr;

    if (Type == EMIAPlayerClimbType::Wall) return Row->Wall_MoveBS;
    if (Type == EMIAPlayerClimbType::Roping) return Row->Roping_MoveBS;
    return Row->Roping_AirBS;
}

UAnimMontage* AMIAPlayerBase::GetCliffStaggerBackMontage() const {
    if (!CliffStaggerBackInfoSet) return nullptr;
    const auto& Rows = CliffStaggerBackInfoSet->Infos;
    if (const auto* Row = Rows.Find(GetCurrentHoldingItemTag())) return Row->Montage;
    return Rows.Num() ? Rows.CreateConstIterator().Value().Montage : nullptr;
}

UMIABackPackComponent* AMIAPlayerBase::GetBackPackComponent() {
    return BackpackComponent;
}

bool AMIAPlayerBase::ExpandHasItemKind(EItemKind itemKind, int32 InWork, bool bCheckRingSlot, bool bCheckBackpack) {
    if (bCheckRingSlot && StatusManager && StatusManager->CanUseRingItemByKind(itemKind)) return true;
    return bCheckBackpack && BackpackComponent && BackpackComponent->GetClass()->ImplementsInterface(UMIABagInterface::StaticClass())
        && IMIABagInterface::Execute_IsExpandHaveItemKind(BackpackComponent, itemKind, InWork);
}

void AMIAPlayerBase::DecItemById(int32 ItemId, int32 Num) {
    if (Num < 1) return;
    if (UMIADatabaseFunctionLibrary::IsImportantItem(ItemId)) {
        if (auto* Game = UMIAGameInstance::GetGameInstance()) Game->ImportantBag.Take(ItemId, Num);
    } else if (BackpackComponent) BackpackComponent->BackPack.Take(ItemId, Num);
    if (StatusManager) StatusManager->UpdateAllSettingItemList();
}

void AMIAPlayerBase::DebugSufferAbyssCurse() {
}

void AMIAPlayerBase::DebugIncontinence() {
}

void AMIAPlayerBase::DebugChangeHoldingItem(int32 ItemId) {
}

bool AMIAPlayerBase::ConsumeItem(int32 ItemId) {
    if (!HasItemId(ItemId, false, true, true)) return false;
    DecItemById(ItemId, 1);
    return true;
}

bool AMIAPlayerBase::CheckStartGimmickInteractAbility(EGimmickInput gimmickInput) {
    if (gimmickInput == EGimmickInput::AltAction && CheckRopeRemove()) return true;
    if (gimmickInput == EGimmickInput::Activate &&
        (CheckRopeClimb() || CheckRopeSetForRopeClimb() || CheckHakenSet() || CheckFishing())) return true;
    return AbilitySystemComponent && AbilitySystemComponent->GetCurrentAbility(PlayerTag(TEXT("Action.Take.Backpack")));
}

bool AMIAPlayerBase::CheckRopeSetForRopeClimb() {
    auto* Gimmick = GimmickInteraction ? GimmickInteraction->PeekCurrentGimmick() : nullptr;
    if (!Gimmick || !Gimmick->GetClass()->ImplementsInterface(UMIAKaginematsuInterface::StaticClass())) return false;

    const auto Action = PlayerTag(TEXT("Action.Rope.Set"));
    if (!HasRope() || !RopeInteractingGimmick.IsValid() || IsSetupRope(Gimmick) || HasGameplayTag(Action) ||
        !Gimmick->GetGimmickTags().HasTag(PlayerTag(TEXT("Event.Overlap.Gimmick.Kaginematsu.CanSet")))) return false;
    return TryActivateAbilityByTagWithArgument(Action, FMIAExecAbilityArgument{});
}

bool AMIAPlayerBase::CheckRopeRemove() {
    auto* Gimmick = GimmickInteraction ? GimmickInteraction->PeekCurrentGimmick() : nullptr;
    if (!Gimmick || !Gimmick->GetClass()->ImplementsInterface(UMIAKaginematsuInterface::StaticClass())) return false;

    const auto& Flags = Gimmick->GetGimmickTags();
    if (!RopeInteractingGimmick.IsValid() || !IsSetupRope(Gimmick) ||
        !Flags.HasTag(PlayerTag(TEXT("Event.Overlap.Gimmick.Kaginematsu.CanRemove")))) return false;
    const bool bAbove = Flags.HasTag(PlayerTag(TEXT("Event.Overlap.Gimmick.Kaginematsu.Top")));
    return TryActivateAbilityByTag(PlayerTag(bAbove ? TEXT("Action.Rope.Remove.Top") : TEXT("Action.Rope.Remove.Below")));
}

bool AMIAPlayerBase::CheckRopeClimb() {
    auto* Gimmick = GimmickInteraction ? GimmickInteraction->PeekCurrentGimmick() : nullptr;
    if (!Gimmick || !Gimmick->GetClass()->ImplementsInterface(UMIAKaginematsuInterface::StaticClass())) return false;

    if (!RopeInteractingGimmick.IsValid()) return false;
    const bool bInstalled = IsSetupRope(Gimmick);
    if (!bInstalled) {
        const auto* Game = UMIAGameInstance::GetGameInstance();
        auto* Supporter = RefSupporterReg.Get();
        if ((Game && !Game->bIsHelloMode) || !IsValid(Supporter) || Supporter->GetIsDead() ||
            Supporter->HasGameplayTag(PlayerTag(TEXT("State.RegRope")))) return false;
    }
    const auto& Flags = Gimmick->GetGimmickTags();
    if (!Flags.HasTag(PlayerTag(TEXT("Event.Overlap.Gimmick.Kaginematsu.CanGetOn")))) return false;
    const bool bAbove = Flags.HasTag(PlayerTag(TEXT("Event.Overlap.Gimmick.Kaginematsu.Top")));
    const bool bCatch = Flags.HasTag(PlayerTag(TEXT("Event.Overlap.Gimmick.Kaginematsu.Catch")));
    const FGameplayTag Action = bCatch ? PlayerTag(TEXT("Action.Rope.Catch")) :
        bInstalled ? PlayerTag(bAbove ? TEXT("Action.Rope.Mantling.TopDown") : TEXT("Action.Rope.Mantling.BottomUp")) :
        PlayerTag(bAbove ? TEXT("Action.RegRope.Start.Top") : TEXT("Action.RegRope.Start.Bottom"));
    return Action.IsValid() && TryActivateAbilityByTagWithArgument(Action, FMIAExecAbilityArgument{});
}

bool AMIAPlayerBase::CheckHakenSet() {
    auto* Gimmick = GimmickInteraction ? GimmickInteraction->PeekCurrentGimmick() : nullptr;
    if (!Gimmick || !Gimmick->GetClass()->ImplementsInterface(UMIAKaginematsuInterface::StaticClass())) return false;

    if (!Gimmick->ActorHasTag(TEXT("HakenFoundation")) || IMIAKaginematsuInterface::Execute_IsHakenSet(Gimmick) ||
        !HasItem(PlayerTag(TEXT("Item.Device.Haken")), true, true)) return false;
    TryActivateAbilityByTag(PlayerTag(TEXT("Action.Haken.Set")));
    return true;
}

bool AMIAPlayerBase::CheckFishing() {
    auto* Gimmick = GimmickInteraction ? GimmickInteraction->PeekCurrentGimmick() : nullptr;
    if (!Gimmick || !Gimmick->GetClass()->ImplementsInterface(UMIAFishingPointInterface::StaticClass())) return false;
    if (!HasGameplayTag(PlayerTag(TEXT("Event.Overlap.Gimmick.FishingPoint"))) ||
        !HasItem(PlayerTag(TEXT("Item.Device.FishingRod")), true, false)) return false;
    if (AbilitySystemComponent && FishingGAClass) AbilitySystemComponent->TryActivateAbilityByClass(FishingGAClass, true);
    return true;
}

void AMIAPlayerBase::ChangeClothes(bool bRoomwear) {
    if (auto* Parts = FindComponentByClass<UMIAModularCharacterComponent>()) {
        Parts->bRoomwear = bRoomwear;
        if (StatusManager) {
            const auto& Attr = StatusManager->Attribute;
            Parts->BP_SyncChangePartsMesh(Attr.Appearance, Attr.EquipCostume, {}, false, bRoomwear, Attr.Whistle, Attr.bSecondWhistle);
        }
    }
}

void AMIAPlayerBase::CatchRope() {
    AddGameplayTag(PlayerTag(TEXT("Flag.Player.Rope.Catched")));
    if (!RopeActor) return;
    RopeActor->bGrabbed = true;
    RopeActor->bUpdatedCableLocAndLen = false;
    for (auto* Cable : {RopeActor->CableFirst, RopeActor->CableMiddle, RopeActor->CableSecond}) {
        if (Cable) Cable->SetVisibility(true, true);
    }
    auto* Anchor = RopeInteractingGimmick.Get();
    if (Anchor && Anchor->GetClass()->ImplementsInterface(UMIAKaginematsuInterface::StaticClass())) {
        IMIAKaginematsuInterface::Execute_HideDummyRope(Anchor, false);
    }
    UMIABlueprintLibrary::SetActorDisabled(RopeActor, false);
    RopeActor->OnCatchRope();
}

bool AMIAPlayerBase::CanUseRangedWeapon() const {
    const auto Held = GetCurrentHoldingItemTag();
    if (Held != PlayerTag(TEXT("Item.Weapon.Ranged.Bow")) && Held != PlayerTag(TEXT("Item.Weapon.Ranged.Handgun"))) return true;
    if (!HoldingItemManagerComponent || !Cast<AMIAHoldingItem_RangedWeaponBase>(HoldingItemManagerComponent->CurrentHoldingItem)) return true;
    if (!StatusManager) return false;
    FMIAItem Weapon, Ammo;
    StatusManager->GetSelectWeapon(Weapon, Ammo);
    if (Ammo.ID < 0 || Ammo.Num == 0) return false;
    const auto WeaponKind = UMIADatabaseFunctionLibrary::GetItemWeaponKind(Weapon.ID);
    const auto AmmoKind = UMIADatabaseFunctionLibrary::GetMIAItemInfomation(Ammo.ID).Kind;
    return (WeaponKind == EWeaponKind::WK_Gun && AmmoKind == EItemKind::IK_Bullet) ||
           (WeaponKind == EWeaponKind::WK_Bow && AmmoKind == EItemKind::IK_Arrow);
}

bool AMIAPlayerBase::CanStatusActionMenuShortcut() const {
    return false;
}

bool AMIAPlayerBase::CanShowWallClimbingIcon() const {
    return !bIsDisabled && !GetIsDead() && !HasGameplayTag(FGameplayTag::RequestGameplayTag(TEXT("Event.Overlap.Gimmick.Kaginematsu.IsIn.Top"), false));
}

bool AMIAPlayerBase::CanEvade() const {
    for (const auto* Blocker : {TEXT("State.Interacting.Ozen"), TEXT("Flag.Player.Stamina.Penalty"),
            TEXT("DetrimentalEffect.Player.Paralyze"), TEXT("Flag.Player.OverWeight"),
            TEXT("DetrimentalEffect.Player.Injured.Leg")}) {
        if (HasGameplayTag(PlayerTag(Blocker))) return false;
    }
    if (IsRegPlayerMode()) return true;
    if (HasGameplayTag(PlayerTag(TEXT("DetrimentalEffect.Player.Starving"))) || !StatusManager) return false;
    const auto Unlocked = [this](ESkillEffectKind Kind) {
        return StatusManager->GetSkillNewEffectValue(Kind, static_cast<ESkillSubCategory>(0)) != 0.f;
    };
    if (!Unlocked(ESkillEffectKind::SEK_Evasion_Lifted)) return false;
    const auto Held = GetCurrentHoldingItemTag();
    if (HasGameplayTag(PlayerTag(TEXT("State.ComboAttacking")))) {
        if (Held.MatchesTag(PlayerTag(TEXT("Item.Weapon.Melee.Pickel"))) && !Unlocked(ESkillEffectKind::SEK_Evasion_Cancel_Pickel)) return false;
        if (Held.MatchesTag(PlayerTag(TEXT("Item.Weapon.Melee.Machete"))) && !Unlocked(ESkillEffectKind::SEK_Evasion_Cancel_Machete)) return false;
    } else if (HasGameplayTag(PlayerTag(TEXT("State.Aiming")))) {
        if (Held.MatchesTag(PlayerTag(TEXT("Item.Weapon.Ranged.Handgun"))) && !Unlocked(ESkillEffectKind::SEK_Evasion_Cancel_Gun)) return false;
        if (Held.MatchesTag(PlayerTag(TEXT("Item.Weapon.Ranged.Bow"))) && !Unlocked(ESkillEffectKind::SEK_Evasion_Cancel_Bow)) return false;
    }
    if (HasGameplayTag(PlayerTag(TEXT("Action.JumpDodge")))) return false;
    const auto* Move = GetCharacterMovement();
    if (Move && (Move->MovementMode == MOVE_Flying ? Move->CurrentFloor.FloorDist > 5.f : Move->IsFalling())) return false;
    return GetEvadeMontage(static_cast<EMIAEvadeType>(0), false) != nullptr;
}

bool AMIAPlayerBase::CanAutoRetrieveRope() const {
    return false;
}

bool AMIAPlayerBase::CanAddItems(const TArray<FMIAItem>& List) {
    auto* Game = UMIAGameInstance::GetGameInstance();
    FMIABagBase Pack, Important;
    if (BackpackComponent) Pack = BackpackComponent->BackPack;
    if (Game) Important = Game->ImportantBag;
    for (const auto& Item : List) {
        if (UMIADatabaseFunctionLibrary::IsImportantItem(Item.ID)) { if (!Game || !Important.Put(Item)) return false; }
        else if (!BackpackComponent || !Pack.Put(Item)) return false;
    }
    return true;
}

bool AMIAPlayerBase::CanAddItem(const int32 ID, const int32 Num) {
    const FMIAItem Candidate = UMIADatabaseFunctionLibrary::MakeMIAItem(ID, Num, INDEX_NONE);
    return CanAddItems({Candidate});
}

bool AMIAPlayerBase::CanAddEvenOneItem(const TArray<FMIAItem>& List) {
    return true;
}






void AMIAPlayerBase::BP_OnPressedShortcutKey(EMIAFlowEnum& OutPin, const EShortcutKey Key, bool bRightButton) {
    OutPin = EMIAFlowEnum::Continue;
    if (IsInSafeHouse() || HasGameplayTag(PlayerTag(TEXT("State.Death"))) ||
        HasGameplayTag(PlayerTag(TEXT("State.Interacting.Ozen"))) ||
        HasGameplayTag(PlayerTag(TEXT("Flag.IsInSequencer"))) || IsRegPlayerMode() || !StatusManager) return;
    if (HasGameplayTag(PlayerTag(TEXT("Action")))) return;
    if (HasGameplayTag(PlayerTag(TEXT("State"))) &&
        !HasGameplayTag(PlayerTag(TEXT("State.Roping.Battle"))) &&
        !HasGameplayTag(PlayerTag(TEXT("State.Roping"))) &&
        !HasGameplayTag(PlayerTag(TEXT("State.Climbing")))) return;
    if (HoldingItemManagerComponent) HoldingItemManagerComponent->ChangeHoldingItem(0);
    OutPin = EMIAFlowEnum::Break;
}





void AMIAPlayerBase::BP_OnChangedSkillLevel(ESkillKind Kind) {
}





void AMIAPlayerBase::ASSequenceStart() {
    IMIAPlayerInterface::Execute_OnSequenceStart(this);
}

void AMIAPlayerBase::ASSequenceEnd() {
    IMIAPlayerInterface::Execute_OnSequenceEnd(this);
}

void AMIAPlayerBase::ASResetLocationInfo(const FVector Location) {
    LastStandingLocation = Location;
    IsOffLedge = true;
    if (StatusManager) StatusManager->InitializeRisingLoadLocation(Location);
    if (CliffStaggerBackComponent) CliffStaggerBackComponent->SetPreviewResetOrigin(GetActorLocation());
    LastResetLocation = Location;
}

bool AMIAPlayerBase::ASIsBusy(const bool bIsEvent, const bool bIsTutorial) {
    if (bIsEvent && GetIsDead()) return true;
    for (auto Name : {TEXT("State.Aiming"),TEXT("State.Throwing"),TEXT("State.Viewing"),TEXT("State.EnemyWatching"),
        TEXT("State.Charging"),TEXT("State.Climbing"),TEXT("State.Roping")}) {
        if (HasGameplayTag(FGameplayTag::RequestGameplayTag(Name, false))) return true;
    }
    return bIsTutorial && (HasGameplayTag(FGameplayTag::RequestGameplayTag(TEXT("Flag.Player.Dashing"), false)) ||
        HasGameplayTag(FGameplayTag::RequestGameplayTag(TEXT("State.Crouching"), false)));
}

void AMIAPlayerBase::AddItems(const TArray<FMIAItem>& List) {
    if (!CanAddItems(List)) return;
    auto* Game = UMIAGameInstance::GetGameInstance();
    for (const auto& Item : List) {
        if (UMIADatabaseFunctionLibrary::IsImportantItem(Item.ID)) { if (Game) Game->ImportantBag.Put(Item); }
        else if (BackpackComponent) BackpackComponent->BackPack.Put(Item);
    }
    if (StatusManager) StatusManager->UpdateAllSettingItemList();
}

void AMIAPlayerBase::AddItem(const int32 ID, const int32 Num) {
    if (ID <= 0 || Num <= 0) return;
    TArray<FMIAItem> Items;
    Items.Add(UMIADatabaseFunctionLibrary::MakeMIAItem(ID, Num, -1));
    AddItems(Items);
}

void AMIAPlayerBase::AddGenericPurposeInteger(int32 idx, int32 Val) {
    if (GenericPurposIntegers.IsValidIndex(idx)) GenericPurposIntegers[idx] += Val;
}

float AMIAPlayerBase::GetHealth() const {
    return StatusManager ? StatusManager->Life : 1000.f;
}

float AMIAPlayerBase::GetMaxHealth() const {
    return StatusManager ? StatusManager->GetMaxLife() : 1000.f;
}

bool AMIAPlayerBase::GetIsDead() const {
    return StatusManager && StatusManager->Life <= 0.f;
}

void AMIAPlayerBase::EnterPreviewCrawlArea(UObject* Area) {
    if (bCrawlBlocked || !Area || ActiveCrawlAreas.Contains(Area)) return;
    ActiveCrawlAreas.Add(Area);
    const auto Tag = FGameplayTag::RequestGameplayTag(TEXT("State.Crouching"),false);
    if (!TryActivateAbilityByTag(Tag) && !HasGameplayTag(Tag)) bCrawlRequested = true;
}
void AMIAPlayerBase::LeavePreviewCrawlArea(UObject* Area) {
    if (bCrawlBlocked || !Area) return;
    ActiveCrawlAreas.Remove(Area);
    if (ActiveCrawlAreas.Num() == 0) {
        const auto Tag = FGameplayTag::RequestGameplayTag(TEXT("State.Crouching"),false);
        if (AbilitySystemComponent && Tag.IsValid()) AbilitySystemComponent->BP_CancelAbility(Tag);
        bCrawlRequested = false;
    }
}

FGameplayTag AMIAPlayerBase::PlayerTag(const TCHAR* NameToFind) {
    return FGameplayTag::RequestGameplayTag(FName(NameToFind), false);
}

bool AMIAPlayerBase::IsRegPlayerMode() const {
    const auto* Game = UMIAGameInstance::GetGameInstance();
    return static_cast<int32>(SpawnType) != 0 || (Game && Game->bRegMode);
}

int32 AMIAPlayerBase::RopeActorIndex(AMIAGimmickBase* Gimmick) {
    if (!Gimmick || !Gimmick->GetWorld()) return INDEX_NONE;
    TArray<AActor*> Anchors;
    UGameplayStatics::GetAllActorsOfClassWithTag(Gimmick, AMIAGimmickBase::StaticClass(), TEXT("RelatedToSetup"), Anchors);
    return Anchors.IndexOfByKey(Gimmick);
}

void AMIAPlayerBase::SetPreviewRopeGimmick(AMIAGimmickBase* Gimmick) {
    RopeInteractingGimmick = Gimmick;
}

AMIAGimmickBase* AMIAPlayerBase::GetPreviewRopeGimmick() const {
    return RopeInteractingGimmick.Get();
}

void AMIAPlayerBase::AdvanceCapsuleRadius() {
    auto* Capsule = GetCapsuleComponent();
    if (!Capsule || RadiusElapsed >= RadiusDuration) {
        GetWorldTimerManager().ClearTimer(CapsuleRadiusTimer);
        return;
    }
    RadiusElapsed = FMath::Min(RadiusDuration, RadiusElapsed + 0.05f);
    const float Remaining = 1.f - RadiusElapsed / RadiusDuration;
    const float Alpha = FMath::Sqrt(FMath::Max(0.f, 1.f - Remaining * Remaining));
    Capsule->SetCapsuleSize(FMath::Lerp(RadiusFrom, RadiusTo, Alpha), Capsule->GetUnscaledCapsuleHalfHeight(), true);
}

void AMIAPlayerBase::RefreshAfterPause() {
    IsR3ButtonToggle = false;
    if (CurrentL2R3AbilitiesTag.IsValid() && AbilitySystemComponent) {
        AbilitySystemComponent->BP_CancelAbility(CurrentL2R3AbilitiesTag);
    }
    if (auto* PC = GetController()) {
        if (PC->GetClass()->ImplementsInterface(UMIAAbyssControllerInterface::StaticClass())) {
            IMIAAbyssControllerInterface::Execute_SetAttentionHelp(PC, false);
        }
    }
    const auto Running = CurrentAbilities.Array();
    for (auto* Ability : Running) {
        if (IsValid(Ability) && Ability->GetClass()->ImplementsInterface(UMIAPlayerInterface::StaticClass())) {
            IMIAPlayerInterface::Execute_OnClosedPauseMenu(Ability);
        }
    }
    const int32 CurrentId = GetCurrentHoldingItemId();
    if (CurrentId > 0 && StatusManager && HoldingItemManagerComponent && UMIADatabaseFunctionLibrary::IsWeaponSlot(CurrentId)) {
        FMIAItem Selected, Setting;
        StatusManager->GetSelectWeapon(Selected, Setting);
        if (CurrentId != Selected.ID) HoldingItemManagerComponent->ChangeHoldingItem(Selected.ID);
    }
}

int32 AMIAPlayerBase::ResolveBackpackForSkills() const {
    if (StatusManager) {
        const auto& Bits = StatusManager->Attribute.SkillManager.ReleaseFlags;
        for (int32 Id = 54; Id >= 49; --Id) {
            if (Bits.IsValidIndex(Id / 8) && (Bits[Id / 8] & (1 << (Id & 7)))) return Id >= 52 ? 3803 : 3802;
        }
    }
    return 3801;
}
