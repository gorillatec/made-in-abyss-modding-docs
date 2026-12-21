#pragma once
#include "CoreMinimal.h"
#include "MIAPictureBookFeatures.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAPictureBookFeatures {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FText Infomation;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ReleaseVal;
    
    FMIAPictureBookFeatures();
};

