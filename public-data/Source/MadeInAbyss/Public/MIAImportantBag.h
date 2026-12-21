#pragma once
#include "CoreMinimal.h"
#include "MIABagBase.h"
#include "MIAImportantBag.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAImportantBag : public FMIABagBase {
    GENERATED_BODY()
public:
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<int32> TakeOverItems;
    
public:
    FMIAImportantBag();
};

