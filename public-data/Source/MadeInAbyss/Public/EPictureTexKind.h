#pragma once
#include "CoreMinimal.h"
#include "EPictureTexKind.generated.h"

UENUM(BlueprintType)
enum class EPictureTexKind : uint8 {
    PTK_Item,
    PTK_Enemy,
    PTK_Character,
};

