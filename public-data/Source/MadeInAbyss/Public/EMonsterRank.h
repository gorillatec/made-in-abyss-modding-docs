#pragma once
#include "CoreMinimal.h"
#include "EMonsterRank.generated.h"

UENUM(BlueprintType)
enum class EMonsterRank : uint8 {
    MR_Enemy,
    MR_MediumBoss,
    MR_Boss,
    MR_Gimmick,
};

