#pragma once
#include "CoreMinimal.h"
#include "ESkillCategory.generated.h"

UENUM(BlueprintType)
enum class ESkillCategory : uint8 {
    SKC_None,
    SKC_Battle,
    SKC_Exploration,
    SKC_Craft,
};

