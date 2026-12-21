#include "MIAGA_Player_ClimbWall_MantleDown.h"
#include "MIAPlayerBase.h"
#include "MIAClimbWallComponent.h"
#include "GameFramework/CharacterMovementComponent.h"

UMIAGA_Player_ClimbWall_MantleDown::UMIAGA_Player_ClimbWall_MantleDown() {
}

void UMIAGA_Player_ClimbWall_MantleDown::OnMoveToFinished() {
    bMoveFailed = false;
    if (RefPlayer && RefPlayer->GetCharacterMovement()) RefPlayer->GetCharacterMovement()->StopMovementImmediately();
    if (RefClimbWallComponent) RefClimbWallComponent->bNeedMoveTo = false;
}

void UMIAGA_Player_ClimbWall_MantleDown::OnMoveToFailed() {
    OnMontageFailed();
}

void UMIAGA_Player_ClimbWall_MantleDown::OnMontageFinished() {
    auto* Player = RefPlayer;
    const bool Falling = bMoveFailed || !RefClimbWallComponent;
    if (IsActive()) K2_EndAbility();
    if (Player) Player->TryActivateAbilityByTag(FGameplayTag::RequestGameplayTag(Falling ? TEXT("State.Falling") : TEXT("State.Climbing"),false));
}

void UMIAGA_Player_ClimbWall_MantleDown::OnMontageFailed() {
    bMoveFailed = true;
    if (IsActive()) K2_EndAbility();
}


