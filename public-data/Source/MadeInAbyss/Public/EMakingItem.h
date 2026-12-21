#pragma once
#include "CoreMinimal.h"
#include "EMakingItem.generated.h"

UENUM(BlueprintType)
enum class EMakingItem : uint8 {
    MI_Name,
    MI_Voice,
    MI_Face,
    MI_EyeColor,
    MI_SkinColor,
    MI_Hair,
    MI_HairColor,
    MI_InnerColor,
    MI_RoomWear,
    MI_RightEyeColor,
    MI_LeftEyeColor,
};

