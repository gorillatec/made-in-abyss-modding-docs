#pragma once
#include "CoreMinimal.h"
#include "MIAItem.h"
#include "MIABagBase.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIABagBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAItem> Items;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float AddMaxWeight;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float WeightIncreaseRate;
    
    FMIABagBase();

public:
    int32 Units(int32 ItemID) const;
    int32 Take(int32 ItemID, int32 Amount);
    bool Put(const FMIAItem& Value);
    float TotalWeight() const;
};

