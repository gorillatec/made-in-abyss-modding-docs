#pragma once
#include "CoreMinimal.h"
#include "UObject/SoftObjectPath.h"
#include "MIAHoldingItemWhistleIndividualInfo.generated.h"

USTRUCT(BlueprintType)
struct FMIAHoldingItemWhistleIndividualInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ItemId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FSoftObjectPath SkeletalMeshPath_Explorer;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FSoftObjectPath SkeletalMeshPath_RoomwearM;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FSoftObjectPath SkeletalMeshPath_RoomwearF;
    
    MADEINABYSS_API FMIAHoldingItemWhistleIndividualInfo();
};

