#pragma once
#include "CoreMinimal.h"
#include "EItemListMenuSubProcess.generated.h"

UENUM(BlueprintType)
enum class EItemListMenuSubProcess : uint8 {
    ILMSP_ThrowAway,
    ILMSP_MoveRuck,
    ILMSP_MoveItembox,
    ILMSP_Other,
    ILMSP_Equip,
    ILMSP_Synthesize,
};

