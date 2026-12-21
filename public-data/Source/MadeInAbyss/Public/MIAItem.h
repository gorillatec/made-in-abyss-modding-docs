#pragma once
#include "CoreMinimal.h"
#include "MIAItem.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAItem {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ID;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Num;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Work;
    
    // Native-only equipment reservation. Not a serialized or replicated field.
    int32 EquipWork = 0;

    FMIAItem();
};

