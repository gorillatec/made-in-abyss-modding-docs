#pragma once
#include "CoreMinimal.h"
#include "EUIWarningKind.generated.h"

UENUM(BlueprintType)
enum class EUIWarningKind : uint8 {
    UWK_None,
    UWK_LackOfSleep,
    UWK_GoToBedAlready,
    UWK_OverworkDeath,
    UWK_Hungry,
    UWK_Hunger,
    UWK_Drowning,
    UWK_Water,
    UWK_Dehydration,
    UWK_ThirstDeath,
    UWK_Heatstroke,
    UWK_Hot,
    UWK_Warm,
    UWK_Cold,
    UWK_Freeze,
    UWK_Hypothermia,
    UWK_Excreta,
    UWK_FeelGood,
    UWK_FeelSick,
};

