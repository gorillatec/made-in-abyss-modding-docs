#pragma once
#include "CoreMinimal.h"
#include "EQuestTabKind.generated.h"

UENUM(BlueprintType)
enum class EQuestTabKind : uint8 {
    QTK_Main,
    QTK_Free,
    Num,
};

