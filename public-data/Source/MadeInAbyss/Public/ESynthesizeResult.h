#pragma once
#include "CoreMinimal.h"
#include "ESynthesizeResult.generated.h"

UENUM(BlueprintType)
enum class ESynthesizeResult : uint8 {
    SR_OK,
    SR_UnopenedSkill,
    SR_UnopenedRecipe,
    SR_ShortageMaterial,
    SR_Other,
};

