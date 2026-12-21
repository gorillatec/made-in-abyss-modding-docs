#pragma once
#include "CoreMinimal.h"
#include "Engine/DataTable.h"
#include "MIAStatusConstant.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAStatusConstant : public FTableRowBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Value;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FString Description;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIsUptaked;
    
    FMIAStatusConstant();
};

