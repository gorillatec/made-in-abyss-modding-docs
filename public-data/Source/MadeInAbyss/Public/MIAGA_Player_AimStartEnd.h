#pragma once
#include "CoreMinimal.h"
#include "MIAGA_PlayerBase.h"
#include "MIAGA_Player_AimStartEnd.generated.h"

class UAnimMontage;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_AimStartEnd : public UMIAGA_PlayerBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* NormalIdleToAimMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bSkillPlayRate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* PlayMontage;
    
    UMIAGA_Player_AimStartEnd();

private:
    UFUNCTION(BlueprintCallable)
    void OnPlayMontageCompleted();
    
};

