#pragma once
#include "CoreMinimal.h"
#include "AITypes.h"
#include "Navigation/PathFollowingComponent.h"
// Vector is supplied by CoreMinimal.h
#include "Abilities/Tasks/AbilityTask.h"
#include "AIMoveToDelegateDelegate.h"
#include "MIAAbilityTask_AIMoveTo.generated.h"

class AActor;
class UGameplayAbility;
class UMIAAbilityTask_AIMoveTo;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAAbilityTask_AIMoveTo : public UAbilityTask {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FAIMoveToDelegate OnSuccessed;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FAIMoveToDelegate OnFailed;
    
    UMIAAbilityTask_AIMoveTo();

protected:
    UFUNCTION(BlueprintCallable)
    void OnNoPath();
    
    UFUNCTION(BlueprintCallable)
    void OnMoveCompleted(FAIRequestID RequestID, TEnumAsByte<EPathFollowingResult::Type> MovementResult);
    
    UFUNCTION(BlueprintCallable)
    void OnAtGoal();
    
public:
    UFUNCTION(BlueprintCallable)
    static UMIAAbilityTask_AIMoveTo* AIMoveTo(UGameplayAbility* OwningAbility, FName TaskInstanceName, FVector TargetLocation, AActor* TargetActor, float AcceptanceRadius, bool bStopOnOverlap, bool bToReachableLocation, FVector QueryExtent);
    
};

