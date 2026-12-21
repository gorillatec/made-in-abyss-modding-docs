#include "MIAGA_Player_CrouchBase.h"
#include "MIAPlayerBase.h"
#include "Components/CapsuleComponent.h"
#include "Engine/World.h"

UMIAGA_Player_CrouchBase::UMIAGA_Player_CrouchBase() {
    this->bWantUnequipHoldingItem = true;
    this->bWantEquipHoldingItem = true;
    this->bDisableMove = true;
    this->bForceCloseRingMenu = true;
    this->CanStandUp = false;
}

void UMIAGA_Player_CrouchBase::OnTick(float deltaTime) {
    if (!RefPlayer || !RefPlayer->GetWorld() || !RefPlayer->GetCapsuleComponent()) { CanStandUp = false; return; }
    const auto* Default = RefPlayer->GetClass()->GetDefaultObject<AMIAPlayerBase>()->GetCapsuleComponent();
    const auto* Capsule = RefPlayer->GetCapsuleComponent();
    const float Half = Default->GetScaledCapsuleHalfHeight();
    const FVector Center = RefPlayer->GetActorLocation() + FVector::UpVector * (Half - Capsule->GetScaledCapsuleHalfHeight());
    CanStandUp = !RefPlayer->GetWorld()->OverlapBlockingTestByChannel(Center,FQuat::Identity,Capsule->GetCollisionObjectType(),
        FCollisionShape::MakeCapsule(Capsule->GetScaledCapsuleRadius(), Half), FCollisionQueryParams(NAME_None,false,RefPlayer));
}



