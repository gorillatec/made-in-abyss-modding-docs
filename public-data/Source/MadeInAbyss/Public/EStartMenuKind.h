#pragma once
#include "CoreMinimal.h"
#include "EStartMenuKind.generated.h"

UENUM(BlueprintType)
enum class EStartMenuKind : uint8 {
    SMK_Quest,
    SMK_Map,
    SMK_Status,
    SMK_Item,
    SMK_Craft,
    SMK_Skill,
    SMK_Memo,
};

