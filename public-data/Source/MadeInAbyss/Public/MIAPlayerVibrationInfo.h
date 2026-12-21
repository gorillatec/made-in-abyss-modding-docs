#pragma once
#include "CoreMinimal.h"
#include "Templates/SubclassOf.h"
#include "MIAPlayerVibrationInfo.generated.h"

class UCameraShake;

USTRUCT(BlueprintType)
struct FMIAPlayerVibrationInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UCameraShake> CameraShake;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float CameraShakeScale;
    
    MADEINABYSS_API FMIAPlayerVibrationInfo();
};

