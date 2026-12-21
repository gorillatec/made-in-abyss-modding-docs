#pragma once
#include "CoreMinimal.h"
#include "EMIASeekerLayeredBlendType.generated.h"

UENUM(BlueprintType)
enum class EMIASeekerLayeredBlendType : uint8 {
    None,
    LowerBody,
    UpperBody,
    LeftArm,
    RightArm,
    PostUpperBody,
    TypeMax,
};

