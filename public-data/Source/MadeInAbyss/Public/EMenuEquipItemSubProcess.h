#pragma once
#include "CoreMinimal.h"
#include "EMenuEquipItemSubProcess.generated.h"

UENUM(BlueprintType)
enum class EMenuEquipItemSubProcess : uint8 {
    MEISP_ChangeItem,
    MEISP_ChangeRing,
    MEISP_Remove,
    MEISP_ThrowAway,
    MEISP_EquipmentSet,
    MEISP_MoveBox,
    MEISP_MoveRuck,
    MEISP_Other,
};

