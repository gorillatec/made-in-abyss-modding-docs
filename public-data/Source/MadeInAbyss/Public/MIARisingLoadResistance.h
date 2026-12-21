#pragma once
#include "CoreMinimal.h"
#include "MIARisingLoadResistance.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIARisingLoadResistance {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    uint8 Level;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float RisingAccumulation;
    
    FMIARisingLoadResistance();
};

