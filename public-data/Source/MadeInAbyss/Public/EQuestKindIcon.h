#pragma once
#include "CoreMinimal.h"
#include "EQuestKindIcon.generated.h"

UENUM(BlueprintType)
enum class EQuestKindIcon : uint8 {
    QKI_Main,
    QKI_Guild,
    QKI_Chara,
    QKI_Hide,
};

