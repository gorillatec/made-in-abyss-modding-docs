#pragma once
#include "CoreMinimal.h"
#include "Engine/DataTable.h"
#include "MIACharacterAppearance.h"
#include "MIAEquipCostume.h"
#include "MIAModularCharaInfo.generated.h"

class UBlendSpaceBase;

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAModularCharaInfo : public FTableRowBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ID;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIACharacterAppearance Appearance;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAEquipCostume Costume;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<int32> AdditionalParts;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float CapsuleHalf;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSoftObjectPtr<UBlendSpaceBase> IdleBlendSpace;
    
    FMIAModularCharaInfo();
};

