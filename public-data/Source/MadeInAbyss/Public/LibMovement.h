#pragma once
#include "CoreMinimal.h"
// Transform is supplied by CoreMinimal.h
// Vector is supplied by CoreMinimal.h
#include "Kismet/BlueprintFunctionLibrary.h"
#include "GameplayTagContainer.h"
#include "EMIAErrorCodeEnum.h"
#include "Templates/SubclassOf.h"
#include "LibMovement.generated.h"

class AActor;
class ACharacter;
class UObject;

UCLASS(Blueprintable)
class MADEINABYSS_API ULibMovement : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    ULibMovement();

    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
    static void TurnYourButt2D(const UObject* WorldContext, float& OutAbsYaw, AActor* MyActor, const AActor* TargetActor, float InterpSpeed);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
    static bool TargetIsCircleInside(const UObject* WorldContext, const TSubclassOf<AActor> ActorClass, const FGameplayTagContainer TagContainer, FVector Center, float Radius);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
    static void RInterpToVector2D(const UObject* WorldContext, float& OutAbsYaw, float& OutYaw, AActor* MyActor, FVector TargetLocation, float InterpSpeed);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
    static void RInterpToActor2D(const UObject* WorldContext, float& OutAbsYaw, float& OutYaw, AActor* MyActor, const AActor* TargetActor, float InterpSpeed);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
    static FVector GetNavMeshLocation(const UObject* WorldContext, EMIAErrorCodeEnum& OutPin, const AActor* Actor, FVector TargetLocation);
    
    UFUNCTION(BlueprintCallable)
    static void GetLookAtTransform(FTransform& OutTransform, FVector StartLocation, FVector TargetLocation);
    
    UFUNCTION(BlueprintCallable)
    static bool GetLookAtTarget(FVector& LookAtVector, FVector& TargetLocation, float& Distance, const AActor* CenterActor, const AActor* TargetActor, float DistanceLimit);
    
    UFUNCTION(BlueprintCallable)
    static float GetDistanceToTarget(const ACharacter* MyActor, const ACharacter* TargetActor, const bool bIncludeCapsuleRadius, const bool bDistance2D, const float ForwardOffset);
    
    UFUNCTION(BlueprintCallable)
    static void CheckConeAndDistance(EMIAErrorCodeEnum& OutPin, float& Distance, float& Angle, const AActor* CenterActor, const AActor* TargetActor, float DistanceMin, float DistanceMax, float HalfAngle);
    
};

