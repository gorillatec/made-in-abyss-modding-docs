#pragma once
#include "CoreMinimal.h"
#include "ECorrectionKind.generated.h"

UENUM(BlueprintType)
enum class ECorrectionKind : uint8 {
    ECK_Offensive,
    ECK_Defensive,
    ECK_Life,
    ECK_R_BluePoison,
    ECK_R_RedPoison,
    ECK_R_Numbness,
    ECK_R_TamaPoison,
    ECK_R_ArmInjury,
    ECK_R_LegInjury,
    ECK_S_Stamina,
    ECK_S_Satiety,
    ECK_Critical,
    Num,
};

