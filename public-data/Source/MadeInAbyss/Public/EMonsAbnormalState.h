#pragma once
#include "CoreMinimal.h"
#include "EMonsAbnormalState.generated.h"

UENUM(BlueprintType)
enum class EMonsAbnormalState : uint8 {
    MAS_None,
    MAS_BluePoison,
    MAS_RedPoison,
    MAS_TamaPoison,
    MAS_Numbness,
    Num,
};

