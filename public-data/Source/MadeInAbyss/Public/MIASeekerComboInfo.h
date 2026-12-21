#pragma once
#include "CoreMinimal.h"
#include "MIASeekerComboIndividualInfo.h"
#include "MIASeekerComboInfo.generated.h"

USTRUCT(BlueprintType)
struct FMIASeekerComboInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIASeekerComboIndividualInfo> NormalCombos;
    
    MADEINABYSS_API FMIASeekerComboInfo();
};

