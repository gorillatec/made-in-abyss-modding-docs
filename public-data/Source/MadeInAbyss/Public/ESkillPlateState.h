#pragma once
#include "CoreMinimal.h"
#include "ESkillPlateState.generated.h"

UENUM(BlueprintType)
enum class ESkillPlateState : uint8 {
    SPS_Unlearnded,
    SPS_Learnable,
    SPS_Mastery,
};

