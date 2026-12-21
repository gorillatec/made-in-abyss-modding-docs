#pragma once
#include "CoreMinimal.h"
// Rotator is supplied by CoreMinimal.h
// Vector is supplied by CoreMinimal.h
#include "Abilities/Tasks/AbilityTask.h"
#include "InterpToDelegateDelegate.h"
#include "MIAAbilityTask_InterpTo.generated.h"

class UGameplayAbility;
class UMIAAbilityTask_InterpTo;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAAbilityTask_InterpTo : public UAbilityTask {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FInterpToDelegate OnFinished;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FInterpToDelegate OnAlmostArrived;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FInterpToDelegate OnFailed;
    
    UMIAAbilityTask_InterpTo();

    UFUNCTION(BlueprintCallable)
    static UMIAAbilityTask_InterpTo* InterpTo(UGameplayAbility* OwningAbility, FName TaskInstanceName, FVector inTargetLocation, FRotator inTargetRotation, float inLocationInterpSpeed, float inRotationInterpSpeed, float inLocationAcceptanceRadius, float inRotationAcceptanceDegree, float inAlmostArrivedRadius);
    
};

