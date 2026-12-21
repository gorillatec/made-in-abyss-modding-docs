#pragma once
#include "CoreMinimal.h"
#include "EMoodDecreaseKind.generated.h"

UENUM(BlueprintType)
enum class EMoodDecreaseKind : uint8 {
    MDK_Damage,
    MDK_PartnerEscape,
    MDK_Poison,
    MDK_SiteDestruction,
    MDK_Fatigue,
    MDK_Satiety,
    MDK_Temperature,
    MDK_Pity,
};

