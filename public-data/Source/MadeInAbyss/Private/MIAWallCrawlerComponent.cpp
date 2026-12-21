#include "MIAWallCrawlerComponent.h"
#include "MIAEnemyBase.h"
#include "GameFramework/CharacterMovementComponent.h"
#include "Engine/World.h"
#include "GameFramework/Pawn.h"

UMIAWallCrawlerComponent::UMIAWallCrawlerComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->CharacterOwner = NULL;
    this->OwnerMovementComponent = NULL;
    this->WallTerritory = NULL;
    this->bLookDown = false;
}

void UMIAWallCrawlerComponent::WalkWallTo(float deltaTime, FVector Destination, FVector AimLocation, float MaxTurnSpeed) {
    if (!CharacterOwner || !OwnerMovementComponent) return;
    const FVector Delta = Destination - CharacterOwner->GetActorLocation();
    const FVector Up = CharacterOwner->GetActorUpVector();
    const FVector Facing = (AimLocation - CharacterOwner->GetActorLocation()).GetSafeNormal();
    if (!Facing.IsNearlyZero()) {
        const auto Goal = FRotationMatrix::MakeFromXZ(Facing, Up).Rotator();
        CharacterOwner->SetActorRotation(FMath::RInterpConstantTo(CharacterOwner->GetActorRotation(), Goal, deltaTime, MaxTurnSpeed));
    }
    OwnerMovementComponent->AddInputVector(FVector::VectorPlaneProject(Delta,Up).GetSafeNormal());
}

bool UMIAWallCrawlerComponent::PushToWall(float deltaTime, bool bForceUpdate) {
    if (!CharacterOwner || CharacterOwner->bIsDisabled) return false;
    if (!bForceUpdate && (!OwnerMovementComponent || OwnerMovementComponent->GetLastUpdateVelocity().IsNearlyZero())) return false;
    UWorld* World = GetWorld();
    if (!World) return false;
    CharacterOwner->AddActorLocalOffset(FVector(0.f, 0.f, -1000.f * deltaTime), true);
    const FVector Center = CharacterOwner->GetActorLocation();
    const FVector Up = CharacterOwner->GetActorUpVector();
    const FVector Forward = CharacterOwner->GetActorForwardVector();
    const FVector Right = CharacterOwner->GetActorRightVector();
    const FVector Starts[] = { Center, Center + 50.f * Forward, Center - 50.f * Forward,
                               Center + 50.f * Right, Center - 50.f * Right };
    const FVector End = Center - 500.f * Up;
    const FCollisionQueryParams Query(NAME_None, false, CharacterOwner);
    FVector Normal = FVector::ZeroVector;
    int32 Count = 0;
    for (const FVector& Start : Starts) {
        FHitResult Hit;
        if (World->LineTraceSingleByChannel(Hit, Start, End, ECC_Visibility, Query) && !Cast<APawn>(Hit.GetActor())) {
            Normal += Hit.ImpactNormal;
            ++Count;
        }
    }
    if (!Count) {
        CharacterOwner->AddActorLocalRotation(FRotator(-180.f * deltaTime, 0.f, 0.f));
        return false;
    }
    Normal /= static_cast<float>(Count);
    if (!bForceUpdate) Normal = (Up + Normal) * 0.5f;
    const FVector WallUp = ((Up + Normal.GetSafeNormal()) * 0.5f).GetSafeNormal();
    CharacterOwner->SetActorRotation(FRotationMatrix::MakeFromZX(WallUp, Forward).Rotator());
    return true;
}

void UMIAWallCrawlerComponent::OnOverlapEnd(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex) {
    if (OtherActor && OtherActor->GetClass()->GetFName() == TEXT("BP_TerritoryWallCrawler_C")) bInsideWallTerritory = false;
}

void UMIAWallCrawlerComponent::OnOverlapBegin(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex, bool bFromSweep, const FHitResult& SweepResult) {
    if (OtherActor && OtherActor->GetClass()->GetFName() == TEXT("BP_TerritoryWallCrawler_C")) bInsideWallTerritory = true;
}

bool UMIAWallCrawlerComponent::IsInWallTerritory() const {
    return bInsideWallTerritory;
}


