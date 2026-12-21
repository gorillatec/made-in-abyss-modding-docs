#pragma once
#include "CoreMinimal.h"
#include "EItemProperty.generated.h"

UENUM(BlueprintType)
enum class EItemProperty : uint8 {
    IP_Available,
    IP_Subtractable,
    IP_MenuAvailable,
    IP_BanThrowAway,
    IP_StoneLantern,
    IP_RetentionPeriod,
};

