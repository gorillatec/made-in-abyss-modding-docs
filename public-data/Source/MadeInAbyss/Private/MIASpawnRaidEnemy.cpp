#include "MIASpawnRaidEnemy.h"
#include "Kismet/GameplayStatics.h"
#include "GameFramework/Character.h"
#include "GameFramework/CharacterMovementComponent.h"

AMIASpawnRaidEnemy::AMIASpawnRaidEnemy(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->SpawnStartTimes.AddDefaulted(1);
    this->TerritoryOffset = -200.00f;
    this->FlyHeight = 100.00f;
}

bool AMIASpawnRaidEnemy::IsGround() {
    auto* Player = UGameplayStatics::GetPlayerCharacter(this,0);
    return !Player || (Player->GetCharacterMovement() && Player->GetCharacterMovement()->IsMovingOnGround());
}


