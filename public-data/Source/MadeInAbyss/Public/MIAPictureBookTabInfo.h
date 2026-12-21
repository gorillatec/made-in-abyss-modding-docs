#pragma once
#include "CoreMinimal.h"
#include "MIAPictureBookTabInfo.generated.h"

class UListCursor;

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAPictureBookTabInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<int32> Items;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UListCursor* ListCursor;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<uint8> ReleaseFlags;
    
    FMIAPictureBookTabInfo();
};

