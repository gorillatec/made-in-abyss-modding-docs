#pragma once
#include "CoreMinimal.h"
#include "MIASeekerSkillParamFloat.h"
#include "MIASeekerClimbAnimRate.generated.h"

USTRUCT(BlueprintType)
struct FMIASeekerClimbAnimRate {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerSkillParamFloat Normal;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerSkillParamFloat InjuredLeg;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerSkillParamFloat InjuredArm;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerSkillParamFloat InjuredBoth;
    
    MADEINABYSS_API FMIASeekerClimbAnimRate();
};

