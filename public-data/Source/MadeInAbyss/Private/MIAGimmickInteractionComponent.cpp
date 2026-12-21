#include "MIAGimmickInteractionComponent.h"
#include "MIAGimmickBase.h"
#include "MIACharacterBase.h"

UMIAGimmickInteractionComponent::UMIAGimmickInteractionComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->CurrentGimmick = NULL;
    this->InteractionCollisionComponent = NULL;
}

void UMIAGimmickInteractionComponent::StopInteraction(bool& bBusy) {
    bBusy = false;
    if (!IsBusy()) return;
    if (!CurrentGimmick->Stop(GetOwner())) {
        bBusy = true;
        return;
    }
    if (IsValid(CurrentGimmick)) CurrentGimmick->SetBusy(false);
    CurrentGimmick = nullptr;
}

void UMIAGimmickInteractionComponent::SetInteractionCollision(UActorComponent* InteractionCollision) {
    InteractionCollisionComponent = InteractionCollision;
}

bool UMIAGimmickInteractionComponent::IsBusy() const {
    return IsValid(CurrentGimmick) && CurrentGimmick->IsBusy();
}

void UMIAGimmickInteractionComponent::Interact(bool& bBusy, EGimmickInput gimmickInput) {
    bBusy = IsBusy();
    if (bBusy) return;
    auto* Participant = GetOwner();
    if (!Participant) return;
    const FVector Origin = Participant->GetActorLocation();
    using FCandidate = TPair<float, AMIAGimmickBase*>;
    TArray<FCandidate> Available;
    bool bPrune = false;
    for (int32 Slot = 0; Slot < InteractableGimmicks.Num(); ++Slot) {
        auto* Point = InteractableGimmicks[Slot];
        if (!IsValid(Point) || !Point->IsInteractable(EGimmickInput::Any)) {
            if (IsValid(Point)) Point->UpdateButtonHelp(true, true);
            if (InteractableGimmicks.IsValidIndex(Slot) && InteractableGimmicks[Slot] == Point) {
                InteractableGimmicks[Slot] = nullptr;
                bPrune = true;
            }
            continue;
        }
        if (Point->IsInteractableNow(Participant, gimmickInput)) {
            Available.Emplace(FVector::DistSquared(Point->GetActorLocation(), Origin), Point);
        }
    }
    if (bPrune) InteractableGimmicks.RemoveSwap(nullptr);
    if (!Available.Num()) return;
    Available.StableSort([](const FCandidate& A, const FCandidate& B) { return A.Key < B.Key; });
    FGameplayTagContainer Blocked;
    auto AddBlock = [&Blocked](const TCHAR* Name) {
        const auto Tag = FGameplayTag::RequestGameplayTag(FName(Name), false);
        if (Tag.IsValid()) Blocked.AddTag(Tag);
    };
    for (const TCHAR* Name : {TEXT("Action"), TEXT("State.Damage"), TEXT("State.Death"),
        TEXT("State.Dodging"), TEXT("State.Jumping"), TEXT("State.Falling"), TEXT("State.EnemyWatching"),
        TEXT("State.Aiming"), TEXT("State.Crouching"), TEXT("State.ComboAttacking"), TEXT("State.Throwing"),
        TEXT("State.Guard"), TEXT("State.RegRope"), TEXT("Flag.Player.OverWeight"), TEXT("State.Viewing"),
        TEXT("Flag.Player.Stamina.Penalty")}) {
        AddBlock(Name);
    }
    if (Available[0].Value->GimmickId != 5) {
        AddBlock(TEXT("State.Roping"));
        AddBlock(TEXT("State.Climbing"));
    }
    auto* Character = Cast<AMIACharacterBase>(Participant);
    if (!Character) return;
    for (const auto& Candidate : Available) {
        auto* Point = Candidate.Value;
        if (!IsValid(Point)) continue;
        // The first blocked candidate stops the search. A declined event tries the next.
        if (Point->GimmickId != 80 && Character->HasAnyMatchingGameplayTags(Blocked) &&
            !Character->HasAnyMatchingGameplayTags(Point->IgnoreBusyCheckTags)) return;
        if (!Point->Interact(Participant, gimmickInput)) continue;
        CurrentGimmick = Point;
        Point->SetBusy(true);
        bBusy = true;
        return;
    }
}

UActorComponent* UMIAGimmickInteractionComponent::GetInteractionCollision() {
    return InteractionCollisionComponent;
}

AMIAGimmickBase* UMIAGimmickInteractionComponent::GetCurrentGimmick() {
    return NULL;
}

void UMIAGimmickInteractionComponent::CancelHold(bool& bBusy, EGimmickInput gimmickInput) {
    bBusy = false;
    if (!IsBusy()) return;
    if (!CurrentGimmick->CancelHold(GetOwner(), gimmickInput)) {
        bBusy = true;
        return;
    }
    if (IsValid(CurrentGimmick)) CurrentGimmick->SetBusy(false);
    CurrentGimmick = nullptr;
}

void UMIAGimmickInteractionComponent::AddGimmick(AMIAGimmickBase* Gimmick, bool bImmediate) {
    if (IsValid(Gimmick) && Gimmick->IsInteractable(EGimmickInput::Any)) {
        (bImmediate ? InteractableGimmicks : AdditionalGimmicks).AddUnique(Gimmick);
    }
}


