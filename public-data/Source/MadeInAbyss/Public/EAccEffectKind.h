#pragma once
#include "CoreMinimal.h"
#include "EAccEffectKind.generated.h"

UENUM(BlueprintType)
enum class EAccEffectKind : uint8 {
    AEK_None,
    AEK_R_BluePoison,
    AEK_R_RedPoison,
    AEK_R_Numbness,
    AEK_R_TamaPoison,
    AEK_R_ArmInjury,
    AEK_R_LegInjury,
    AEK_S_Stamina,
    AEK_S_Satiety,
    AEK_Critical,
    AEK_Life,
    AEK_Offensive,
};

