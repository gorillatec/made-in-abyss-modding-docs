#pragma once
#include "CoreMinimal.h"
#include "EOptionCategory.generated.h"

UENUM(BlueprintType)
enum class EOptionCategory : uint8 {
    OC_Game,
    OC_Operation,
    OC_Sound,
    OC_PC,
};

