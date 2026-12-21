#pragma once
#include "CoreMinimal.h"
#include "EMIADecoratorDirection.generated.h"

UENUM(BlueprintType)
enum class EMIADecoratorDirection : uint8 {
    DIR_Up,
    DIR_Down,
    DIR_Forward,
    DIR_Backward,
    DIR_Right,
    DIR_Left,
};

