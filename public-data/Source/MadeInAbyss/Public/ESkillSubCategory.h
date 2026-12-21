#pragma once
#include "CoreMinimal.h"
#include "ESkillSubCategory.generated.h"

UENUM(BlueprintType)
enum class ESkillSubCategory : uint8 {
    SSC_None,
    SSC_Cooking,
    SSC_Item,
    SSC_Bow,
    SSC_Gun,
    SSC_Box,
    SSC_Climbing,
    SSC_Rope,
    SSC_Transport,
    SSC_Move,
    SSC_Robust,
    SSC_Collecting,
    SSC_Pickel,
    SSC_Machete,
    SSC_Avoidance,
    SSC_Arrow,
    SSC_Bullet,
};

