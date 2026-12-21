#include "LibMovement.h"
#include "Templates/SubclassOf.h"
#include "GameFramework/Character.h"
#include "Components/CapsuleComponent.h"
#include "Kismet/GameplayStatics.h"
#include "GameFramework/Actor.h"
#include "NavigationSystem.h"
#include "LibUtilities.h"

ULibMovement::ULibMovement() {
}

void ULibMovement::TurnYourButt2D(const UObject* WorldContext, float& OutAbsYaw, AActor* MyActor, const AActor* TargetActor, float InterpSpeed) {
    if (!MyActor || !TargetActor) return;
    float Yaw = 0.f;
    RInterpToVector2D(WorldContext, OutAbsYaw, Yaw, MyActor, 2.f * MyActor->GetActorLocation() - TargetActor->GetActorLocation(), InterpSpeed);
}

bool ULibMovement::TargetIsCircleInside(const UObject* WorldContext, const TSubclassOf<AActor> ActorClass, const FGameplayTagContainer TagContainer, FVector Center, float Radius) {
    TArray<AActor*> Actors;
    ULibUtilities::GetAllActorsOfGameplayTags(WorldContext, ActorClass, TagContainer, true, Actors);
    for (auto* Actor : Actors) {
        if (Actor && FVector::Dist2D(Actor->GetActorLocation(), Center) <= Radius) return true;
    }
    return false;
}

void ULibMovement::RInterpToVector2D(const UObject* WorldContext, float& OutAbsYaw, float& OutYaw, AActor* MyActor, FVector TargetLocation, float InterpSpeed) {
    if (!MyActor) return;
    FRotator Facing = MyActor->GetActorRotation();
    const float TargetYaw = (TargetLocation - MyActor->GetActorLocation()).Rotation().Yaw;
    FRotator Goal = Facing;
    Goal.Yaw = TargetYaw;
    if (WorldContext) {
        Facing = FMath::RInterpTo(Facing, Goal, UGameplayStatics::GetWorldDeltaSeconds(WorldContext), InterpSpeed);
        MyActor->SetActorRotation(Facing);
    }
    OutYaw = FRotator::NormalizeAxis(TargetYaw - Facing.Yaw);
    OutAbsYaw = FMath::Abs(OutYaw);
}

void ULibMovement::RInterpToActor2D(const UObject* WorldContext, float& OutAbsYaw, float& OutYaw, AActor* MyActor, const AActor* TargetActor, float InterpSpeed) {
    if (TargetActor) RInterpToVector2D(WorldContext, OutAbsYaw, OutYaw, MyActor, TargetActor->GetActorLocation(), InterpSpeed);
}

FVector ULibMovement::GetNavMeshLocation(const UObject* WorldContext, EMIAErrorCodeEnum& OutPin, const AActor* Actor, FVector TargetLocation) {
    OutPin = EMIAErrorCodeEnum::Failed;
    FNavLocation Result;
    auto* Nav = WorldContext ? FNavigationSystem::GetCurrent<UNavigationSystemV1>(WorldContext->GetWorld()) : nullptr;
    if (Nav && Nav->ProjectPointToNavigation(TargetLocation, Result)) {
        OutPin = EMIAErrorCodeEnum::Succsess;
        return Result.Location;
    }
    return Actor ? Actor->GetActorLocation() : TargetLocation;
}

void ULibMovement::GetLookAtTransform(FTransform& OutTransform, FVector StartLocation, FVector TargetLocation) {
    OutTransform = FTransform((TargetLocation - StartLocation).Rotation(), StartLocation);
}

bool ULibMovement::GetLookAtTarget(FVector& LookAtVector, FVector& TargetLocation, float& Distance, const AActor* CenterActor, const AActor* TargetActor, float DistanceLimit) {
    if (!CenterActor || !TargetActor) return false;
    const FVector Origin = CenterActor->GetActorLocation();
    LookAtVector = TargetActor->GetActorLocation() - Origin;
    Distance = LookAtVector.Size();
    if (DistanceLimit > 0.f) Distance = FMath::Min(Distance, DistanceLimit);
    LookAtVector.Normalize();
    TargetLocation = Origin + LookAtVector * Distance;
    return true;
}

float ULibMovement::GetDistanceToTarget(const ACharacter* MyActor, const ACharacter* TargetActor, const bool bIncludeCapsuleRadius, const bool bDistance2D, const float ForwardOffset) {
    if (!IsValid(MyActor) || !IsValid(TargetActor)) return 0.f;
    const FVector From = MyActor->GetActorLocation() + MyActor->GetActorForwardVector() * ForwardOffset;
    const FVector Delta = TargetActor->GetActorLocation() - From;
    float Distance = bDistance2D ? Delta.Size2D() : Delta.Size();
    if (bIncludeCapsuleRadius) {
        for (const ACharacter* Character : {MyActor, TargetActor}) {
            if (const auto* Capsule = Character->GetCapsuleComponent()) {
                const FVector Scale = Capsule->GetComponentScale();
                Distance -= FMath::Min(Scale.X, Scale.Y) * Capsule->GetUnscaledCapsuleRadius();
            }
        }
    }
    return Distance;
}

void ULibMovement::CheckConeAndDistance(EMIAErrorCodeEnum& OutPin, float& Distance, float& Angle, const AActor* CenterActor, const AActor* TargetActor, float DistanceMin, float DistanceMax, float HalfAngle) {
    OutPin = EMIAErrorCodeEnum::Failed;
    if (!CenterActor || !TargetActor) return;
    const FVector Delta = TargetActor->GetActorLocation() - CenterActor->GetActorLocation();
    Distance = Delta.Size2D();
    Angle = FRotator::NormalizeAxis(Delta.Rotation().Yaw - CenterActor->GetActorRotation().Yaw);
    if (Distance >= DistanceMin && Distance <= DistanceMax && FMath::Abs(Angle) <= HalfAngle) OutPin = EMIAErrorCodeEnum::Succsess;
}


