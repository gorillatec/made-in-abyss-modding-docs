#pragma once
#include "CoreMinimal.h"
#include "ESupporterVoiceKind.generated.h"

UENUM(BlueprintType)
enum class ESupporterVoiceKind : uint8 {
    Wait,
    Walk,
    Run,
    Worried_Wait,
    Worried_Walk,
    Worried_Run,
    Z_Move,
    Abnormal,
    Down,
    Dead,
    Revive,
    Warp,
    CollectRes,
    GlassRes,
    InBattleRes,
    IsLockonRes,
    GoodHpDamageRes,
    AverageHpDamageRes,
    PoorHpDamageRes,
    AboutToFallRes,
    AbnormalRes,
    CurseRes,
    DeadRes,
    EnumMax,
};

