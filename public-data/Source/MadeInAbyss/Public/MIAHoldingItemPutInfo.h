#pragma once
#include "CoreMinimal.h"
// Rotator is supplied by CoreMinimal.h
// Vector is supplied by CoreMinimal.h
#include "Templates/SubclassOf.h"
#include "MIAHoldingItemPutInfo.generated.h"

class AMIAGimmickBase;

USTRUCT(BlueprintType)
struct FMIAHoldingItemPutInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<AMIAGimmickBase> PutGimmickClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float PutGimmickRadius;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector PutOffsetLocation;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FRotator PutOffsetRotation;
    
    MADEINABYSS_API FMIAHoldingItemPutInfo();
};

