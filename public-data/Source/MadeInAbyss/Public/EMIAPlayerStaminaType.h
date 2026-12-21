#pragma once
#include "CoreMinimal.h"
#include "EMIAPlayerStaminaType.generated.h"

UENUM(BlueprintType)
enum class EMIAPlayerStaminaType : uint8 {
    None,
    Climbing_Dyno_Up,
    Climbing_Dyno_Move,
    Climbing_SuperDyno_Up,
    Climbing_SuperDyno_Move,
    Climbing_Up,
    Climbing_Move,
    Roping_Jump,
    Roping_Up,
    Dash,
    Dodge,
    NormalAttack_Machete,
    NormalAttack_Pickel,
    ChargeAttack_Machete,
    ChargeAttack_Pickel,
};

