#pragma once
#include "CoreMinimal.h"
#include "SimpleTabInfo.generated.h"

class UListCursor;

USTRUCT(BlueprintType)
struct MADEINABYSS_API FSimpleTabInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<int32> IdList;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UListCursor* ListCursor;
    
    FSimpleTabInfo();
};

