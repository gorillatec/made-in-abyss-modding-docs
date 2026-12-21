#pragma once
#include "CoreMinimal.h"
#include "ECUHChoiceType.generated.h"

UENUM(BlueprintType)
enum class ECUHChoiceType : uint8 {
    CCT_RequestOrder,
    CCT_Apprentice,
    CCT_SuccessorTraining,
};

