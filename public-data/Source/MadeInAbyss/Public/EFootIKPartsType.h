#pragma once
#include "CoreMinimal.h"
#include "EFootIKPartsType.generated.h"

UENUM(BlueprintType)
enum class EFootIKPartsType : uint8 {
    Left,
    Right,
    FrontLeft = Left,
    FrontRight = Right,
    HindLeft,
    HindRight,
    Left0 = Left,
    Right0 = Right,
    Left1 = HindLeft,
    Right1 = HindRight,
    Left2,
    Right2,
    Left3,
    Right3,
    Left4,
    Right4,
};

