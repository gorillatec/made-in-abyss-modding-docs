#pragma once
#include "CoreMinimal.h"
#include "MIASeekerSkillParamFloat.h"
#include "MIASeekerMovementParamSkilledSpeed.generated.h"

USTRUCT(BlueprintType)
struct FMIASeekerMovementParamSkilledSpeed {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerSkillParamFloat Speed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerSkillParamFloat AnimRate;
    
    MADEINABYSS_API FMIASeekerMovementParamSkilledSpeed();
};

