#pragma once
#include "CoreMinimal.h"
#include "EItemGradeKind.generated.h"

UENUM(BlueprintType)
enum class EItemGradeKind : uint8 {
    IGK_TreasureOfAbys,
    IGK_SpecialGrade,
    IGK_Grade01,
    IGK_Grade02,
    IGK_Grade03,
    IGK_Grade04,
    IGK_GradeNone,
};

