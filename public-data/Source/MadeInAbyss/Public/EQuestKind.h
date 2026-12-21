#pragma once
#include "CoreMinimal.h"
#include "EQuestKind.generated.h"

UENUM(BlueprintType)
enum class EQuestKind : uint8 {
    QK_None,
    QK_Hello,
    QK_Deep,
    QK_Sub,
    QK_Chara,
};

