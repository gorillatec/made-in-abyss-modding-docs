#include "MIAGimmickBase.h"
#include "MIAPlayerBase.h"
#include "MIACharacterStatus.h"
#include "Kismet/GameplayStatics.h"

AMIAGimmickBase::AMIAGimmickBase(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->Tags.AddDefaulted(1);
    this->GimmickId = -1;
    this->bInteractable = false;
    this->bUseActivate = true;
    this->bUseAltAction = false;
    this->bUseSpAction = false;
    this->bAllowAutoDestroy = true;
    this->bGimmickSerializable = true;
    this->bGimmickMarkable = false;
    this->MappingPointType = EMappingPointType::MPT_None;
    this->GimmickIndex = 0;
    this->LureItemID = 0;
    this->InvitationTime = -1.00f;
    this->bUseSignificance = false;
    this->DefaultSignificance = EGimmickSignificanceLevel::Middle;
}

void AMIAGimmickBase::UpdateButtonHelp_Implementation(bool bBusy, bool bHide) {
}

void AMIAGimmickBase::TurnActorToSelfWhileMoving(AActor* Actor, UObject* SelfObject, const FVector& MoveTo, float Time, float TurnRate) {
    if (!Actor) return;
    const auto* Anchor = Cast<AActor>(SelfObject);
    const auto Center = Anchor ? Anchor->GetActorLocation() : GetActorLocation();
    const FRotator Goal(0.f, (Center - MoveTo).Rotation().Yaw, 0.f);
    if (Time > 0.f) OnTurnActor(Actor, Actor->GetActorRotation(), Goal, Time, TurnRate);
    else Actor->SetActorRotation(Goal);
}

void AMIAGimmickBase::TurnActorToSelf(AActor* Actor, UObject* SelfObject, float Time, float TurnRate) {
    if (Actor) TurnActorToSelfWhileMoving(Actor, SelfObject, Actor->GetActorLocation(), Time, TurnRate);
}

bool AMIAGimmickBase::Stop_Implementation(AActor* Actor) {
    return false;
}

void AMIAGimmickBase::SetHide(bool bHide) {
    const bool bNewGimmickHidden = bHide || bGimmickDisabled;
    if (bGimmickHidden == bNewGimmickHidden) return;
    SetActorHiddenInGame(bNewGimmickHidden);
    OnHiddenInGame(bNewGimmickHidden);
    bGimmickHidden = bNewGimmickHidden;
}

void AMIAGimmickBase::SetDisable(bool bDisable) {
    bGimmickDisabled = bDisable;
    SetHide(false);
}

void AMIAGimmickBase::SetBusy(bool bBusy) {
    bGimmickBusy = bBusy;
}

void AMIAGimmickBase::RemoveGameplayTags(const FGameplayTagContainer& TagContainer) {
}

void AMIAGimmickBase::RemoveGameplayTag(FGameplayTag Tag) {
}

void AMIAGimmickBase::OnTurnActor_Implementation(AActor* Actor, const FRotator& FromRotation, const FRotator& ToRotation, float Time, float TurnRate) {
}

void AMIAGimmickBase::OnMoveActor_Implementation(AActor* Actor, const FVector& FromLocation, const FVector& ToLocation, float Time) {
}


void AMIAGimmickBase::OnChangeSignificance_Implementation(EGimmickSignificanceLevel Significance) {
}

void AMIAGimmickBase::MoveActor(FVector& ToLocation, AActor* Actor, UObject* SelfObject, float Distance, float Time) {
    if (!Actor) return;
    const auto* Anchor = Cast<AActor>(SelfObject);
    const auto Center = Anchor ? Anchor->GetActorLocation() : GetActorLocation();
    const auto From = Actor->GetActorLocation();
    ToLocation = Center + (From-Center).GetSafeNormal2D() * Distance;
    ToLocation.Z = From.Z;
    if (Time > 0.f) OnMoveActor(Actor, From, ToLocation, Time);
    else Actor->SetActorLocation(ToLocation, true);
}

bool AMIAGimmickBase::IsInteractableNow_Implementation(AActor* Actor, EGimmickInput gimmickInput) {
    return false;
}

bool AMIAGimmickBase::IsInteractable_Implementation(EGimmickInput gimmickInput) const {
    if (!bInteractable) return false;
    switch (gimmickInput) {
    case EGimmickInput::Activate: return bUseActivate;
    case EGimmickInput::AltAction: return bUseAltAction;
    case EGimmickInput::SpAction: return bUseSpAction;
    case EGimmickInput::Any: return bUseActivate || bUseAltAction || bUseSpAction;
    default: return false;
    }
}

bool AMIAGimmickBase::IsBusy() const {
    return bGimmickBusy;
}

bool AMIAGimmickBase::Interact_Implementation(AActor* Actor, EGimmickInput gimmickInput) {
    return false;
}


void AMIAGimmickBase::HasRequiredItem(EItemKind RequiredKind, int32 RequiredId, int32 AlternateId, bool& bFound, int32& FoundId) const {
    auto* Player = Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerCharacter(this,0));
    bFound = false;
    FoundId = INDEX_NONE;
    if (!Player) return;
    for (int32 Id : {RequiredId, AlternateId}) {
        if (Id > 0 && Player->HasItemId(Id,true,true,true)) { FoundId = Id; bFound = true; return; }
    }
    if (Player->StatusManager && RequiredKind != EItemKind::IK_Not) {
        FoundId = Player->StatusManager->GetItemIdByKind(RequiredKind);
        bFound = FoundId > 0;
    }
}

void AMIAGimmickBase::GetOwnedGameplayTags(FGameplayTagContainer& TagContainer) const {
}

EMappingPointType AMIAGimmickBase::GetMappingPointType_Implementation() const {
    return EMappingPointType::MPT_None;
}

float AMIAGimmickBase::GetGimmickParameter_Implementation(int32 ParameterId) const {
    return 0.0f;
}

void AMIAGimmickBase::DisableInteraction() {
    bInteractable = false;
}

bool AMIAGimmickBase::CheckAutoDestroy_Implementation(const TArray<AMIAGimmickBase*>& Gimmicks, float deltaTime) {
    return false;
}

bool AMIAGimmickBase::CancelHold_Implementation(AActor* Actor, EGimmickInput gimmickInput) {
    return false;
}

void AMIAGimmickBase::AddGameplayTags(const FGameplayTagContainer& TagContainer) {
}

void AMIAGimmickBase::AddGameplayTag(FGameplayTag Tag) {
    GimmickTags.AddTag(Tag);
}


