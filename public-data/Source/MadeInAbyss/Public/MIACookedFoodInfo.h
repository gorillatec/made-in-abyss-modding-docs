#pragma once
#include "CoreMinimal.h"
#include "UObject/SoftObjectPath.h"
#include "EMIACookingEffectType.h"
#include "MIACookedFoodInfo.generated.h"

USTRUCT(BlueprintType)
struct FMIACookedFoodInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ItemId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FSoftObjectPath BPPath;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMIACookingEffectType EffectType;
    
    MADEINABYSS_API FMIACookedFoodInfo();
};

