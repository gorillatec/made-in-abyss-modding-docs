#pragma once
#include "CoreMinimal.h"
#include "EStorageSite.generated.h"

UENUM(BlueprintType)
enum class EStorageSite : uint8 {
    SS_Backpack,
    SS_Subpack,
    SS_Equip,
    SS_ItemBox,
    SS_Important,
    SS_Tent,
    SS_None,
};

