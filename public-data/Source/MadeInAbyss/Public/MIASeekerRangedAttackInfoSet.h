#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "MIASeekerSkillParamFloat.h"
#include "MIASeekerRangedAttackInfoSet.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIASeekerRangedAttackInfoSet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerSkillParamFloat BowRange;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerSkillParamFloat BowReloadPlayRate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerSkillParamFloat GunAimSpeed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float GunRange;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Gun3102Range;
    
    UMIASeekerRangedAttackInfoSet();

};

