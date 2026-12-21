#pragma once
#include "CoreMinimal.h"
#include "MIASupporterWeaponInfo.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIASupporterWeaponInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ID;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Bullet;
    
    FMIASupporterWeaponInfo();
};

