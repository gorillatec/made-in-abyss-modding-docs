#pragma once
#include "CoreMinimal.h"
#include "EMonsAbnormalState.h"
#include "EMonsFractureSite.h"
#include "MIAMonsterAttackInfomation.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAMonsterAttackInfomation {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float AttackPower;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMonsFractureSite FractureSite;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float FractureProbability;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMonsAbnormalState AbnormalState;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float OccurAbnormal;
    
    FMIAMonsterAttackInfomation();
};

