#pragma once
#include "CoreMinimal.h"
#include "EOptionPlateKind.generated.h"

UENUM(BlueprintType)
enum class EOptionPlateKind : uint8 {
    OPK_Gauge,
    OPK_Switch,
    OPK_MessageSpeed,
    OPK_DisplayLanguage,
    OPK_VoiceLanguage,
    OPK_ScreenMode,
    OPK_Resolution,
    OPK_Quality,
    OPK_HelpGuide,
    OPK_Difficulty,
    OPK_KeyConfig,
};

