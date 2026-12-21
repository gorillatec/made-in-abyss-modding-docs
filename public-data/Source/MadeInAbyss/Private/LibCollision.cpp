#include "LibCollision.h"
#include "GameFramework/Actor.h"
#include "Components/ShapeComponent.h"
#include "Components/PrimitiveComponent.h"
#include "Engine/World.h"
#include "Kismet/GameplayStatics.h"
#include "LibUtilities.h"
#include "Engine/Engine.h"

ULibCollision::ULibCollision() {
}

void ULibCollision::SphereExplosionHitCheck(const UObject* WorldContext, TArray<AActor*>& OutActors, const FGameplayTagContainer TagContainer, FVector Center, float RadiusMin, float RadiusMax) {
    TArray<AActor*> Actors;
    ULibUtilities::GetAllActorsOfGameplayTags(WorldContext, AActor::StaticClass(), TagContainer, true, Actors);
    OutActors.Reset();
    for (auto* Candidate : Actors) {
        if (!IsValid(Candidate)) continue;
        const float D = FVector::Dist(Candidate->GetActorLocation(), Center);
        const float R = Candidate->GetSimpleCollisionRadius();
        if (D + R >= RadiusMin && D - R <= RadiusMax) OutActors.AddUnique(Candidate);
    }
}

void ULibCollision::SetShapeCollisionEnabled(AActor* Actor, FName TagName, bool bEnable) {
    if (!Actor) return;
    TInlineComponentArray<UShapeComponent*> Shapes(Actor);
    for (auto* Shape : Shapes) {
        if (Shape && (TagName.IsNone() || Shape->ComponentHasTag(TagName))) {
            Shape->SetCollisionEnabled(bEnable ? ECollisionEnabled::QueryOnly : ECollisionEnabled::NoCollision);
        }
    }
}

void ULibCollision::RingExplosionHitCheck(const UObject* WorldContext, TArray<AActor*>& OutActors, const FGameplayTagContainer TagContainer, FVector Center, float RadiusMin, float RadiusMax, float Height, float RotationYaw, float Angle) {
    TArray<AActor*> Actors;
    ULibUtilities::GetAllActorsOfGameplayTags(WorldContext, AActor::StaticClass(), TagContainer, true, Actors);
    OutActors.Reset();
    for (auto* Candidate : Actors) {
        if (!IsValid(Candidate)) continue;
        const FVector Delta = Candidate->GetActorLocation() - Center;
        const float D = Delta.Size2D();
        const float R = Candidate->GetSimpleCollisionRadius();
        if (D + R < RadiusMin || D - R > RadiusMax || FMath::Abs(Delta.Z) > Height + Candidate->GetSimpleCollisionHalfHeight()) continue;
        if (FMath::Abs(FRotator::NormalizeAxis(Delta.Rotation().Yaw - RotationYaw)) <= Angle) OutActors.AddUnique(Candidate);
    }
}

int32 ULibCollision::GetSurfaceTypeFromLocation(const UObject* WorldContext, const FVector Location, const AActor* Actor) {
    UWorld* World = GEngine ? GEngine->GetWorldFromContextObject(WorldContext, EGetWorldErrorMode::ReturnNull) : nullptr;
    if (!World) return INDEX_NONE;
    FCollisionQueryParams Params(TEXT("GetSurfaceType"), false, Actor);
    Params.bReturnPhysicalMaterial = true;
    FHitResult Hit;
    const FVector Offset(0.f, 0.f, 50.f);
    if (!World->LineTraceSingleByChannel(Hit, Location + Offset, Location - Offset, ECC_Visibility, Params) ||
        !Hit.PhysMaterial.IsValid()) return INDEX_NONE;
    return static_cast<int32>(UGameplayStatics::GetSurfaceType(Hit));
}

int32 ULibCollision::GetSurfaceTypeFrom2Points(const UObject* WorldContext, const FVector StartLocation, const FVector EndLocation) {
    UWorld* World = WorldContext ? WorldContext->GetWorld() : nullptr;
    if (!World) return INDEX_NONE;
    FHitResult Hit;
    FCollisionQueryParams Params;
    Params.bReturnPhysicalMaterial = true;
    if (!World->LineTraceSingleByChannel(Hit, StartLocation, EndLocation, ECC_Visibility, Params) || !Hit.PhysMaterial.IsValid()) {
        return INDEX_NONE;
    }
    return static_cast<int32>(UGameplayStatics::GetSurfaceType(Hit));
}

int32 ULibCollision::GetSurfaceType(const UObject* WorldContext, const AActor* Actor) {
    if (!Actor) return 0;
    const auto Center = Actor->GetActorLocation();
    const FVector HalfHeight(0, 0, Actor->GetSimpleCollisionHalfHeight() + 1.f);
    return GetSurfaceTypeFrom2Points(WorldContext, Center, Center - HalfHeight);
}

void ULibCollision::ApplyExplosionPointDamage(const UObject* WorldContext, AActor* Actor, AActor* Target, const float Damage, const FVector Position, const float Height) {
    if (!Target || !Actor) return;
    const FVector Origin = Position + FVector(0.f, 0.f, Height * .5f);
    const FVector Impact = Target->GetActorLocation();
    FHitResult Hit(Target, Cast<UPrimitiveComponent>(Target->GetRootComponent()), Impact, (Origin - Impact).GetSafeNormal());
    UGameplayStatics::ApplyPointDamage(Target, Damage, (Impact - Origin).GetSafeNormal(), Hit, Actor->GetInstigatorController(), Actor, nullptr);
}


