#pragma once
#include "CoreMinimal.h"
#include "BehaviorTree/BehaviorTreeTypes.h"
// Vector is supplied by CoreMinimal.h
#include "MIAAIBlackboard.h"
#include "MIAAIControllerBase.generated.h"

class AMIAAICharacterBase;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAAIControllerBase : public AMIAAIBlackboard {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIAAICharacterBase* OwnerPawn;
    
    AMIAAIControllerBase(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void SetTickInterval(float Interval);
    
    UFUNCTION(BlueprintCallable)
    bool NavSmoothMove();
    
    UFUNCTION(BlueprintCallable)
    void NavSetup(const FBlackboardKeySelector& TargetKey, float AcceptableRadius, float RerootInterval, float SpeedScale, float RotateInterpSpeed, float OrbitRadius);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool NavIsGoal();
    
    UFUNCTION(BlueprintCallable)
    bool NavFindPath();
    
    UFUNCTION(BlueprintCallable)
    bool FlyMoveTo(const FVector& TargetLoc, const float GoalRadius, const bool bMove2D);
    
    UFUNCTION(BlueprintCallable)
    bool FindEvacuationLocation(const FBlackboardKeySelector& Observed, const FBlackboardKeySelector& CenterKey, const float Length);
    
    UFUNCTION(BlueprintCallable)
    bool FindConeLocation(const FBlackboardKeySelector& Observed, const float RadiusMin, const float RadiusMax, const float StartAngle, const float EndAngle);
    
    UFUNCTION(BlueprintCallable)
    bool FindCircledLocation(const FBlackboardKeySelector& Observed, const FBlackboardKeySelector& CenterKey, const float RadiusMin, const float RadiusMax);
    
    UFUNCTION(BlueprintCallable)
    void CircleMoveSetup(const float Radius, const float HeadAim, const float SpeedScale);
    
    UFUNCTION(BlueprintCallable)
    FVector CircleMove(const float deltaTime);
    
    UFUNCTION(BlueprintCallable)
    bool CheckIsOnNavMesh(FVector Location, FVector& NavLocation);
    
    UFUNCTION(BlueprintCallable)
    bool CheckAvoidWall(const FBlackboardKeySelector& Observed, const float Radius);

private:
    FBlackboardKeySelector PathKey;
    float PathTolerance = 0.f, RepathPeriod = 0.f, PathSpeed = 1.f, PathTurn = 0.f, PathOrbit = 0.f, NextRoute = 0.f;
    float CircleRadius = 0.f, CircleAim = 0.f, CircleSpeed = 1.f;
    FVector CircleCenter = FVector::ZeroVector;
    TArray<FVector> Route;
    int32 RouteStep = 0;
};

