#pragma once
#include "CoreMinimal.h"
#include "Abilities/Tasks/AbilityTask.h"
#include "TickDelegateDelegate.h"
#include "VoidDelegateDelegate.h"
#include "MIAAbilityTask_Tick.generated.h"

class UGameplayAbility;
class UMIAAbilityTask_Tick;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAAbilityTask_Tick : public UAbilityTask {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FTickDelegate OnTick;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVoidDelegate OnExpired;
    
    UMIAAbilityTask_Tick();

    UFUNCTION(BlueprintCallable)
    static UMIAAbilityTask_Tick* TickWithTimeLimit(UGameplayAbility* OwningAbility, FName TaskInstanceName, float inExpiredTime);
    
    UFUNCTION(BlueprintCallable)
    static UMIAAbilityTask_Tick* Tick(UGameplayAbility* OwningAbility, FName TaskInstanceName);

public:
    virtual void TickTask(float DeltaTime) override;
    float ExpireAfter = -1.f;
};

