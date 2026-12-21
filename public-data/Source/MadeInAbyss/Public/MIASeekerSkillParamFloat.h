#pragma once
#include "CoreMinimal.h"
#include "MIASeekerSkillParamFloat.generated.h"

USTRUCT(BlueprintType)
struct FMIASeekerSkillParamFloat {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Before;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float After;
    
    MADEINABYSS_API FMIASeekerSkillParamFloat();
};

