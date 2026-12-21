#pragma once
#include "CoreMinimal.h"
#include "EAbnormalState.generated.h"

UENUM(BlueprintType)
enum class EAbnormalState : uint8 {
    AS_BluePoison,
    AS_RedPoison,
    AS_TamaPoison,
    AS_Numbness,
    AS_ArmInjury,
    AS_LegInjury,
    Num,
};

