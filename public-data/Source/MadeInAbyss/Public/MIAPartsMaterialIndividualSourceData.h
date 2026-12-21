#pragma once
#include "CoreMinimal.h"
#include "MIAPartsMaterialIndividualSourceData.generated.h"

class UTexture2D;

USTRUCT(BlueprintType)
struct FMIAPartsMaterialIndividualSourceData {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSoftObjectPtr<UTexture2D> BloodTexture;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSoftObjectPtr<UTexture2D> BaseTexture;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSoftObjectPtr<UTexture2D> IntensityTexture;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSoftObjectPtr<UTexture2D> NormalTexture;
    
    MADEINABYSS_API FMIAPartsMaterialIndividualSourceData();
};

