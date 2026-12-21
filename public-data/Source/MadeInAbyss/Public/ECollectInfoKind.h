#pragma once
#include "CoreMinimal.h"
#include "ECollectInfoKind.generated.h"

UENUM(BlueprintType)
enum class ECollectInfoKind : uint8 {
    CIK_Floor,
    CIK_Habitat,
    CIK_Name,
    CIK_Feature,
    Num,
};

