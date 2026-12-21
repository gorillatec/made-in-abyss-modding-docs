#pragma once
#include "CoreMinimal.h"
#include "KeyboardSpriteInfo.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FKeyboardSpriteInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ID;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<int32> ConvList;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 DelId;
    
    FKeyboardSpriteInfo();
};

