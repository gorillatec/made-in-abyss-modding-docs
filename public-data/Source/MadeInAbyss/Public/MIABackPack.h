#pragma once
#include "CoreMinimal.h"
#include "MIABagBase.h"
#include "MIABackPack.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIABackPack : public FMIABagBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ID;
    
    FMIABackPack();
};

