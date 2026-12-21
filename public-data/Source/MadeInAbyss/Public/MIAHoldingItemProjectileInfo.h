#pragma once
#include "CoreMinimal.h"
#include "Templates/SubclassOf.h"
#include "MIAHoldingItemProjectileInfo.generated.h"

class AMIAProjectileBase;

USTRUCT(BlueprintType)
struct FMIAHoldingItemProjectileInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<AMIAProjectileBase> ProjectileClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float ProjectileRadius;
    
    MADEINABYSS_API FMIAHoldingItemProjectileInfo();
};

