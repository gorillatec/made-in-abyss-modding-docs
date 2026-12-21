#pragma once
#include "CoreMinimal.h"
// LinearColor is supplied by CoreMinimal.h
#include "MIAPartsColorIndividualSourceData.generated.h"

USTRUCT(BlueprintType)
struct FMIAPartsColorIndividualSourceData {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FLinearColor BaseColor;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FLinearColor ShadowColor;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FLinearColor RimLightColor;
    
    MADEINABYSS_API FMIAPartsColorIndividualSourceData();
};

