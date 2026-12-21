#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "EMIASeekerMiddleWaistStateType.h"
#include "MIAGA_PlayerBase.h"
#include "MIAGA_Player_MiddleWaistBase.generated.h"

class UAnimMontage;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_MiddleWaistBase : public UMIAGA_PlayerBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMIASeekerMiddleWaistStateType StateType;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTag NextGATag;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* PlayMontage;
    
public:
    UMIAGA_Player_MiddleWaistBase();

private:
    UFUNCTION(BlueprintCallable)
    void OnPlayMontageFailed();
    
    UFUNCTION(BlueprintCallable)
    void OnPlayMontageCompleted();
    
};

