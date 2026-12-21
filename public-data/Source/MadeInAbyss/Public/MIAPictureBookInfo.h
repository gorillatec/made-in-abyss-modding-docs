#pragma once
#include "CoreMinimal.h"
#include "Engine/DataTable.h"
#include "MIAPictureBookFeatures.h"
#include "MIAPictureBookInfo.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAPictureBookInfo : public FTableRowBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ID;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAPictureBookFeatures> Features;
    
    FMIAPictureBookInfo();
};

