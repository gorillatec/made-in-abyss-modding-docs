#pragma once
#include "CoreMinimal.h"
#include "MIAGA_Player_SleepMontageInfo.generated.h"

class UAnimMontage;

USTRUCT(BlueprintType)
struct FMIAGA_Player_SleepMontageInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* IdleToSleepLoop;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* SleepToIdle;
    
    MADEINABYSS_API FMIAGA_Player_SleepMontageInfo();
};

