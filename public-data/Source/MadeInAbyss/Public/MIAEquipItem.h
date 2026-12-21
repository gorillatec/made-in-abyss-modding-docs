#pragma once
#include "CoreMinimal.h"
#include "MIAEquipItem.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAEquipItem {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
    TArray<int32> AttachItemIds;
    
    FMIAEquipItem();
};

