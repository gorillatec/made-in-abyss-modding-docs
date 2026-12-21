#pragma once
#include "CoreMinimal.h"
// Vector is supplied by CoreMinimal.h
#include "Kismet/BlueprintFunctionLibrary.h"
#include "GameplayTagContainer.h"
#include "LibCollision.generated.h"

class AActor;
class UObject;

UCLASS(Blueprintable)
class MADEINABYSS_API ULibCollision : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    ULibCollision();

    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
    static void SphereExplosionHitCheck(const UObject* WorldContext, TArray<AActor*>& OutActors, const FGameplayTagContainer TagContainer, FVector Center, float RadiusMin, float RadiusMax);
    
    UFUNCTION(BlueprintCallable)
    static void SetShapeCollisionEnabled(AActor* Actor, FName TagName, bool bEnable);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
    static void RingExplosionHitCheck(const UObject* WorldContext, TArray<AActor*>& OutActors, const FGameplayTagContainer TagContainer, FVector Center, float RadiusMin, float RadiusMax, float Height, float RotationYaw, float Angle);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
    static int32 GetSurfaceTypeFromLocation(const UObject* WorldContext, const FVector Location, const AActor* Actor);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
    static int32 GetSurfaceTypeFrom2Points(const UObject* WorldContext, const FVector StartLocation, const FVector EndLocation);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
    static int32 GetSurfaceType(const UObject* WorldContext, const AActor* Actor);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
    static void ApplyExplosionPointDamage(const UObject* WorldContext, AActor* Actor, AActor* Target, const float Damage, const FVector Position, const float Height);
    
};

