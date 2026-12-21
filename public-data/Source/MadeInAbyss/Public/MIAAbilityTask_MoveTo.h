#pragma once
#include "CoreMinimal.h"
// Rotator is supplied by CoreMinimal.h
// Vector is supplied by CoreMinimal.h
#include "Abilities/Tasks/AbilityTask.h"
#include "MoveToDelegateDelegate.h"
#include "MIAAbilityTask_MoveTo.generated.h"

class UGameplayAbility;
class UMIAAbilityTask_MoveTo;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAAbilityTask_MoveTo : public UAbilityTask {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMoveToDelegate OnFinished;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMoveToDelegate OnAlmostArrived;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMoveToDelegate OnFailed;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMoveToDelegate OnInterrupted;
    
    UMIAAbilityTask_MoveTo();

protected:
    UFUNCTION(BlueprintCallable)
    void OnMoveToInterrupted();
    
public:
    UFUNCTION(BlueprintCallable)
    static UMIAAbilityTask_MoveTo* MoveTo_RotationOnly(UGameplayAbility* OwningAbility, FName TaskInstanceName, FRotator TargetRotation, float RotateInterpSpeed, float RotateAcceptanceDegree);
    
    UFUNCTION(BlueprintCallable)
    static UMIAAbilityTask_MoveTo* MoveTo(UGameplayAbility* OwningAbility, FName TaskInstanceName, FVector TargetLocation, FRotator TargetRotation, float MaxMoveSpeed, float MoveAcceptanceRadius, float RotateInterpSpeed, float RotateAcceptanceDegree, float TargetOffsetZ);

public:
    virtual void TickTask(float DeltaTime) override;
    FVector Destination = FVector::ZeroVector;
    FRotator Facing = FRotator::ZeroRotator;
    float Speed = 0.f, Radius = 0.f, TurnRate = 0.f, Angle = 0.f;
    bool bAtDestination = false;

public:
    FVector PendingLocationCorrection = FVector::ZeroVector;
    FQuat PendingRotationCorrection = FQuat::Identity;
};

