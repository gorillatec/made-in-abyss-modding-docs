#include "MIAKaginematsuHelperComponent.h"
#include "MIACableComponent.h"
#include "Components/SkeletalMeshComponent.h"
#include "Components/ArrowComponent.h"
#include "Components/StaticMeshComponent.h"
#include "Engine/World.h"
#include "GameFramework/Character.h"
#include "MIAGimmickBase.h"
#include "MIAPlayerBase.h"
#include "MIAGameInstance.h"
#include "MIAAISupporterBase.h"
#include "GameFramework/CharacterMovementComponent.h"
#include "Kismet/GameplayStatics.h"

UMIAKaginematsuHelperComponent::UMIAKaginematsuHelperComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->bIgnoreBottomApproach = false;
    this->RefDummyRope = NULL;
    this->RefSetOnDummyRope = NULL;
    this->RefSetOnRopeMesh = NULL;
    this->RefHookRopeMesh = NULL;
    this->RefHookPointArrow = NULL;
    this->SocketNames.AddDefaulted(41);
}

void UMIAKaginematsuHelperComponent::OnStateEndOfPlayer(FGameplayTagContainer Tags, FGameplayTagContainer removedTags) {
}

void UMIAKaginematsuHelperComponent::OnSetOnEnd(FName NotifyName, const FBranchingPointNotifyPayload& BranchingPointNotifyPayload) {
    RopeTickReasons &= ~1u;
    if (!RopeTickReasons) SetComponentTickEnabled(false);
    if (RefSetOnDummyRope) RefSetOnDummyRope->SetVisibility(false, true);
    if (RefDummyRope) {
        RefDummyRope->SetComponentTickEnabled(true);
        RefDummyRope->SetVisibility(true, true);
    }
}

bool UMIAKaginematsuHelperComponent::CheckEnteredTop(AActor* OtherActor, UPrimitiveComponent* OtherComp) {
    return CheckRopeEntry(OtherActor, 1);
}

bool UMIAKaginematsuHelperComponent::CheckEnteredCollisionForCatch(AActor* OtherActor, UPrimitiveComponent* OtherComp) {
    const bool bCatch = CheckRopeEntry(OtherActor, 7);
    if (bCatch) RopeTickReasons |= 2u;
    else RopeTickReasons &= ~2u;
    SetComponentTickEnabled(RopeTickReasons != 0);
    if (auto* Gimmick = Cast<AMIAGimmickBase>(GetOwner())) {
        const auto Falling = FGameplayTag::RequestGameplayTag(FName(TEXT("State.Falling")), false);
        const auto Jumping = FGameplayTag::RequestGameplayTag(FName(TEXT("State.Jumping.Start")), false);
        if (bCatch) {
            Gimmick->IgnoreBusyCheckTags.AddTag(Falling);
            Gimmick->IgnoreBusyCheckTags.AddTag(Jumping);
        } else {
            Gimmick->IgnoreBusyCheckTags.RemoveTag(Falling);
            Gimmick->IgnoreBusyCheckTags.RemoveTag(Jumping);
        }
    }
    return bCatch;
}

bool UMIAKaginematsuHelperComponent::CheckEnteredBottom(AActor* OtherActor, UPrimitiveComponent* OtherComp) {
    return !bIgnoreBottomApproach && CheckRopeEntry(OtherActor, 4);
}

void UMIAKaginematsuHelperComponent::BP_ShowDummyRope(UAnimMontage* MontageToPlay, bool bNewSetup) {
    if (RefDummyRope) RefDummyRope->SetVisibility(!bNewSetup);
    if (RefSetOnDummyRope) RefSetOnDummyRope->SetVisibility(bNewSetup);
    if (RefSetOnRopeMesh) RefSetOnRopeMesh->SetVisibility(bNewSetup);
    if (RefHookRopeMesh) RefHookRopeMesh->SetVisibility(true);
    if (RefChara && MontageToPlay) RefChara->PlayAnimMontage(MontageToPlay);
}

void UMIAKaginematsuHelperComponent::BP_RequestMeasureGroundDistance(UArrowComponent* ropeTopArrow, float groundCheckDist) {
    FHitResult Hit;
    float Distance = groundCheckDist;
    if (ropeTopArrow && GetWorld()) {
        const auto From = ropeTopArrow->GetComponentLocation();
        if (GetWorld()->LineTraceSingleByChannel(Hit, From, From - FVector::UpVector * groundCheckDist, ECC_Visibility,
            FCollisionQueryParams(NAME_None,false,GetOwner()))) Distance = Hit.Distance;
    }
    MeasureGroundDistanceCompletedDelegate.Broadcast(Distance);
}

void UMIAKaginematsuHelperComponent::BP_OnReachedTop(AActor* OtherActor, UPrimitiveComponent* OtherComp) {
    BP_OnEnteredCollision(OtherActor,OtherComp,0);
}

void UMIAKaginematsuHelperComponent::BP_OnReachedBottom(AActor* OtherActor, UPrimitiveComponent* OtherComp) {
    if (!bIgnoreBottomApproach) BP_OnEnteredCollision(OtherActor,OtherComp,1);
}

void UMIAKaginematsuHelperComponent::BP_OnLeftTop(AActor* OtherActor, UPrimitiveComponent* OtherComp) {
    BP_OnLeftCollision(OtherActor,OtherComp,0);
}

void UMIAKaginematsuHelperComponent::BP_OnLeftBottom(AActor* OtherActor, UPrimitiveComponent* OtherComp) {
    BP_OnLeftCollision(OtherActor,OtherComp,1);
}

void UMIAKaginematsuHelperComponent::BP_InitDummyRope(UMIACableComponent* dummyRope, UMIACableComponent* setOnDummyRope, USkeletalMeshComponent* setOnRopeMesh, UStaticMeshComponent* hookRopeMesh, UArrowComponent* hookPointArrow, float ropeLength) {
    RefDummyRope = dummyRope;
    RefSetOnDummyRope = setOnDummyRope;
    RefSetOnRopeMesh = setOnRopeMesh;
    RefHookRopeMesh = hookRopeMesh;
    RefHookPointArrow = hookPointArrow;
    if (RefDummyRope) RefDummyRope->CableLength = ropeLength;
    if (RefSetOnDummyRope) RefSetOnDummyRope->CableLength = ropeLength;
    BP_HideDummyRope();
}

void UMIAKaginematsuHelperComponent::BP_HideDummyRope() {
    if (RefDummyRope) RefDummyRope->SetVisibility(false);
    if (RefSetOnDummyRope) RefSetOnDummyRope->SetVisibility(false);
    if (RefSetOnRopeMesh) RefSetOnRopeMesh->SetVisibility(false);
    if (RefHookRopeMesh) RefHookRopeMesh->SetVisibility(false);
}

bool UMIAKaginematsuHelperComponent::CheckRopeEntry(AActor* ActorForCheck, uint8 HelpSlot) {
    auto* Gimmick = Cast<AMIAGimmickBase>(GetOwner());
    auto* Player = Cast<AMIAPlayerBase>(ActorForCheck);
    if (!Gimmick || !Player) return false;
    auto Tag = [](const TCHAR* Name) { return FGameplayTag::RequestGameplayTag(FName(Name), false); };
    auto Has = [&](const TCHAR* Name) { return Player->HasMatchingGameplayTag(Tag(Name)); };
    const auto* Movement = Player->GetCharacterMovement();
    const bool bAirborne = Movement && (Movement->MovementMode == MOVE_Flying
        ? Movement->CurrentFloor.FloorDist > 5.f : Movement->IsFalling());
    const bool bJumpStart = Has(TEXT("State.Jumping.Start"));
    if (HelpSlot == 4 && (bAirborne || bJumpStart)) return false;
    if (HelpSlot == 7 && (Has(TEXT("State.Falling.Fatal")) || !(bAirborne || bJumpStart))) return false;

    auto* Game = UMIAGameInstance::GetGameInstance();
    auto CanUseReg = [Game](AMIAPlayerBase* Candidate) {
        if (!Candidate || (Game && !Game->bIsHelloMode)) return false;
        auto* Reg = Candidate->GetSupporterReg();
        return IsValid(Reg) && !Reg->GetIsDead();
    };
    auto& GimmickTags = Gimmick->GetGimmickTags();
    const bool bVine = GimmickTags.HasTag(Tag(TEXT("Gimmick.RopeVine")));
    const bool bReg = !bVine && HelpSlot != 7 && CanUseReg(Player);
    const bool bSetup = bVine || bReg || Player->IsSetupRope(Gimmick);
    if (!bSetup && HelpSlot != 1) return false;
    const bool bAllowed = bSetup ? !Has(TEXT("Flag.Player.Stamina.Penalty")) &&
        (!bReg || !Has(TEXT("State.RegRope"))) : Player->HasRope();
    const FText& Message = HelpSlot == 7 ? HelpText_Catch : HelpSlot == 4 ? HelpText_ClimbUp
        : bSetup ? HelpText_ClimbDown : HelpText_Set;
    ShowGimmickHelp(HelpSlot, EGimmickInput(0), Message, bAllowed, Player);
    if (bSetup || bAllowed) {
        GimmickTags.AddTag(Tag(bSetup ? TEXT("Event.Overlap.Gimmick.Kaginematsu.CanGetOn")
                                      : TEXT("Event.Overlap.Gimmick.Kaginematsu.CanSet")));
        if (HelpSlot == 1) {
            const auto Top = Tag(TEXT("Event.Overlap.Gimmick.Kaginematsu.Top"));
            GimmickTags.AddTag(Top);
            Player->AddGameplayTag(Top);
        } else {
            const auto Bottom = Tag(TEXT("Event.Overlap.Gimmick.Kaginematsu.Bottom"));
            const auto Catch = Tag(TEXT("Event.Overlap.Gimmick.Kaginematsu.Catch"));
            GimmickTags.AddTag(HelpSlot == 7 ? Catch : Bottom);
            GimmickTags.RemoveTag(HelpSlot == 7 ? Bottom : Catch);
        }
    }
    if (Game && !bVine && HelpSlot != 7 && (!bSetup || bAllowed)) {
        const bool bGetOnTutorial = HelpSlot == 1 ? bSetup : bReg;
        if (!bGetOnTutorial && !Game->IsTutorialViewed(121) && Game->PlayEventNo >= 100332) {
            Game->PlayTutorial(121, true);
        } else if (bGetOnTutorial && !Game->IsTutorialViewed(221) &&
                   CanUseReg(Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerPawn(this, 0)))) {
            Game->PlayTutorial(221, true);
        }
    }
    if (!Has(TEXT("State.Roping")) && !Has(TEXT("State.RegRope")) &&
        !Player->IsRopeInteractingGimmick(Gimmick)) Player->SetPreviewRopeGimmick(Gimmick);
    return true;
}
