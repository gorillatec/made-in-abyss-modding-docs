#pragma once
#include "CoreMinimal.h"
#include "EStorageSite.h"
#include "MIAItem.h"
#include "MIAListItem.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAListItem {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EStorageSite Site;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Index;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAItem Item;
    
    FMIAListItem();
};

