#pragma once
#include "CoreMinimal.h"
#include "EHelpGuideKind.generated.h"

UENUM(BlueprintType)
enum class EHelpGuideKind : uint8 {
    HGK_GamePad,
    HGK_DualShock,
    HGK_Keyboad,
};

