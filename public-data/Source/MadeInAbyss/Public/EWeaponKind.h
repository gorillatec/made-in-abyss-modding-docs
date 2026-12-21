#pragma once
#include "CoreMinimal.h"
#include "EWeaponKind.generated.h"

UENUM(BlueprintType)
enum class EWeaponKind : uint8 {
    WK_Not,
    WK_Pickel,
    WK_Bow,
    WK_Gun,
    WK_Throwing,
    WK_Shield,
    WK_Machete,
    WK_FireCannon,
    WK_Num,
};

